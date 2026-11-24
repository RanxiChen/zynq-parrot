#include "Va7_subsystem.h"
#include "bench.hpp"

#include <bit>

#include <iostream>
#include <sstream>

class CoreTest {
public:
    Bench<Va7_subsystem> bench;
    Va7_subsystem& dut = bench.dut;

    void until(auto condition, const char* what, unsigned limit = 50000) {
        for (unsigned cycle = 0; cycle < limit; ++cycle) {
            dut.eval();
            if (condition()) return;
            bench.tick();
        }
        std::ostringstream message;
        message << "timeout: " << what << " cycle=" << bench.cycles
                << " inited=" << unsigned(dut.fase_inited)
                << " priv=" << unsigned(dut.fase_priv)
                << " fault=" << unsigned(dut.fase_fault)
                << " boot_fault=" << unsigned(dut.boot_fault)
                << " busy=" << unsigned(dut.fase_inst64_busy)
                << " ready=" << unsigned(dut.fase_inst64_ready);
        throw std::runtime_error(message.str());
    }

    void check(uint64_t value, uint64_t want, const char* what) {
        if (value == want) return;
        std::ostringstream message;
        message << what << " got 0x" << std::hex << value << " expected 0x" << want;
        throw std::runtime_error(message.str());
    }

    void start() {
        dut.fase_stop_fetch = 1;
        dut.fase_ext_itr = 0;
        dut.fase_regacc_rd = 0;
        dut.fase_regacc_wt = 0;
        dut.fase_inst64 = 0;
        bench.reset();
        until([&]{return dut.fase_inited && dut.fase_inst64_ready;}, "boot and park");
        check(dut.fase_priv, 3, "boot privilege");
        std::cout << "PASS boot and park @" << bench.cycles << std::endl;
    }

    void write(unsigned reg, uint64_t value) {
        dut.fase_regacc_idx = reg;
        dut.fase_regacc_wdata = value;
        dut.fase_regacc_wt = 1;
        until([&]{return !dut.fase_regacc_busy;}, "GPR write");
        bench.tick();
        dut.fase_regacc_wt = 0;
        dut.eval();
    }

    uint64_t read(unsigned reg) {
        dut.fase_regacc_idx = reg;
        dut.fase_regacc_rd = 1;
        until([&]{return !dut.fase_regacc_busy;}, "GPR read");
        const uint64_t value = dut.fase_regacc_rdata;
        bench.tick();
        dut.fase_regacc_rd = 0;
        dut.eval();
        return value;
    }

    void accept(uint32_t instr) {
        dut.fase_inst64_raw = instr;
        dut.fase_inst64 = 1;
        until([&]{return dut.fase_inst64_ready;}, "injection accept");
        bench.tick();
        dut.fase_inst64 = 0;
        dut.eval();
    }

    void inject(uint32_t instr) {
        accept(instr);
        until([&]{return !dut.fase_inst64_busy;}, "injection completion");
    }

    static uint32_t csrwr(unsigned csr, unsigned rs) {
        return (csr << 20) | (rs << 15) | 0x1073;
    }

    uint64_t csrrd(unsigned csr) {
        inject((csr << 20) | (31 << 7) | 0x2073);
        return read(31);
    }

    void store(uint64_t address, uint64_t value) {
        write(5, address);
        write(6, value);
        inject(0x0062b023); // sd x6,0(x5)
    }

    void resume(uint64_t pc) {
        write(5, pc);
        inject(csrwr(0x341, 5));
        inject(0x0330000f); // fence rw,rw
        dut.fase_stop_fetch = 0;
        accept(0x30200073);
        until([&]{return dut.fase_priv == 0;}, "return to U");
    }

    void trap(unsigned cause, uint64_t pc) {
        until([&]{return dut.fase_priv == 3 && dut.fase_inst64_ready;}, "trap and park");
        dut.fase_stop_fetch = 1;
        check(csrrd(0x341), pc, "trap mepc");
        check(csrrd(0x342), cause, "trap mcause");
    }
};

int main(int argc, char** argv) {
    Verilated::commandArgs(argc, argv);
    try {
        CoreTest test;
        test.start();
        for (unsigned i = 0; i < 32; ++i)
            test.write(i, 0x9a87b654c3210110ull + i);
        for (unsigned i = 0; i < 32; ++i)
            test.check(test.read(i), i ? 0x9a87b654c3210110ull + i : 0, "integer regfile");
        std::cout << "PASS 32 GPR including x0 @" << test.bench.cycles << std::endl;

        test.write(7, 0x1f);
        test.write(8, 0x7fffffffffull);
        test.inject(CoreTest::csrwr(0x3a0, 7));
        test.inject(CoreTest::csrwr(0x3b0, 8));
        test.check(test.csrrd(0x3a0), 0, "pmpcfg0 WARL");
        test.check(test.csrrd(0x3b0), 0, "pmpaddr0 WARL");
        test.write(7, 100);
        test.write(8, 7);
        test.inject(0x00138393); // addi x7,x7,1
        test.check(test.read(7), 101, "one ALU write");
        test.inject(0x0283c533); // div x10,x7,x8
        test.check(test.read(10), 14, "integer divide, late writeback");
        test.write(5, 0x2000);
        test.inject(0x3002a073); // csrs mstatus,x5 (FS)
        test.write(7, 0x3ff0000000000000ull);
        test.inject(0xf2038053); // fmv.d.x f0,x7
        test.inject(0xe2000553); // fmv.x.d x10,f0
        test.check(test.read(10), 0x3ff0000000000000ull, "floating point moves");
        for (uint64_t pattern : {0ull, 0xffffffffffffffffull, 0x9a87b654c3210110ull}) {
            test.write(7, pattern);
            test.inject(0x60239513); // cpop a0,t2
            test.check(test.read(10), std::popcount(pattern), "CPOP");
        }
        std::cout << "PASS M-mode PMP, ALU, DIV, FP and CPOP @" << test.bench.cycles << std::endl;

        test.store(0x80000400, 0xfeedface11223344ull);
        test.inject(0x0002b503); // ld x10,0(x5)
        test.check(test.read(10), 0xfeedface11223344ull, "load-after-store");
        test.inject(0x0000100f); // fence.i
        test.inject(0x12000073); // sfence.vma
        std::cout << "PASS load/store and fences @" << test.bench.cycles << std::endl;

        // Map VA 0x10000 to one U page at PA 0x80004000.
        test.store(0x80001000, (0x80002ull << 10) | 1);
        test.store(0x80002000, (0x80003ull << 10) | 1);
        test.store(0x80003080, (0x80004ull << 10) | 0xdf);
        test.store(0x80004000, 0x0000007300100593ull); // addi a1,x0,1; ecall
        test.store(0x80004008, 0x0000006f3a002573ull); // csrr a0,pmpcfg0; loop
        test.inject(0x0000100f);
        test.write(5, 0x8000000000080001ull);
        test.inject(CoreTest::csrwr(0x180, 5));
        test.inject(0x12000073);
        test.resume(0x10000);
        test.trap(8, 0x10004);
        test.check(test.read(11), 1, "first U instruction");
        std::cout << "PASS Sv39 U-mode ecall and MRET @" << test.bench.cycles << std::endl;

        test.resume(0x10008);
        test.trap(2, 0x10008);
        test.check(test.csrrd(0x343), 0x3a002573, "PMP illegal instruction mtval");
        std::cout << "PASS U-mode PMP access traps @" << test.bench.cycles << std::endl;

        test.resume(0x1000c);
        for (int i = 0; i < 400; ++i) test.bench.tick();
        test.dut.fase_stop_fetch = 1;
        test.dut.fase_ext_itr = 1;
        test.bench.tick();
        test.dut.fase_ext_itr = 0;
        test.until([&]{return test.dut.fase_priv == 3 && test.dut.fase_inst64_ready;}, "external interrupt park");
        test.check(test.csrrd(0x342), 0x800000000000000bull, "external IRQ mcause");
        test.check(test.csrrd(0x341), 0x1000c, "external IRQ mepc");
        std::cout << "PASS external HALT @" << test.bench.cycles << std::endl;

        // Request HALT concurrently with the MRET redirect, before normal issue resumes.
        test.write(5, 0x1000c);
        test.inject(CoreTest::csrwr(0x341, 5));
        test.dut.fase_stop_fetch = 0;
        test.accept(0x30200073);
        test.dut.fase_stop_fetch = 1;
        test.dut.fase_ext_itr = 1;
        test.bench.tick();
        test.dut.fase_ext_itr = 0;
        test.until([&]{return test.dut.fase_priv == 0;}, "early HALT return edge");
        test.until([&]{return test.dut.fase_priv == 3 && test.dut.fase_inst64_ready;}, "early HALT park");
        test.check(test.csrrd(0x342), 0x800000000000000bull, "early HALT cause");
        test.check(test.csrrd(0x341), 0x1000c, "early HALT mepc");
        std::cout << "PASS HALT during MRET handoff @" << test.bench.cycles << std::endl;

        test.accept(0xffffffff);
        test.until([&]{return test.dut.fase_fault;}, "injected illegal instruction");
        test.check(test.dut.fase_inst64_busy, 1, "fault remains busy");
        test.check(test.dut.fase_inst64_ready, 0, "fault blocks injection");
        std::cout << "PASS injected exception stays parked @" << test.bench.cycles << std::endl;
    } catch (const std::exception& error) {
        std::cerr << "FAIL " << error.what() << '\n';
        return 1;
    }
}
