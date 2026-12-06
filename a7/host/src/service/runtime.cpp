#include "service/runtime.hpp"

#include "bytes.hpp"
#include "fase/controller.hpp"
#include "trace/csv.hpp"

#include <algorithm>
#include <cerrno>
#include <sstream>
#include <stdexcept>
#include <iostream>
#include <unistd.h>

namespace zfase {
namespace {
constexpr uint16_t a0 = 10;
constexpr uint16_t a7 = 17;

void write_spans(Controller &controller, const std::vector<MemorySpan> &spans,
                 const uint8_t *data, size_t size)
{
    for (const auto &span : spans) {
        if (size == 0)
            break;
        const auto count = std::min(span.size, size);
        controller.write_physical(span.address, data, count);
        size -= count;
        data += count;
    }
}
}

LinuxService::LinuxService(const AddressSpace &space, uint64_t frequency)
    : space_(space), frequency_(frequency), heap_cursor_(space.heap_begin())
{}

bool LinuxService::valid_fd(uint64_t fd) const
{
    return fd < open_.size() && open_[fd];
}

// Standard descriptor and byte-count outcomes are those observed in M1.
// Compare pk/syscall.c sys_close/sys_read/sys_write; descriptor ownership and
// synchronous buffering below are local to this runtime.
int64_t LinuxService::close(Call &call)
{
    const auto fd = call.args[0];
    if (!valid_fd(fd))
        return -EBADF;
    open_[fd] = false;
    return 0;
}

int64_t LinuxService::read(Call &call)
{
    const auto [fd, address, count] = call.args;
    if (fd != STDIN_FILENO || !valid_fd(fd))
        return -EBADF;
    std::vector<MemorySpan> spans;
    if (!space_.translate(address, count, Access::write, spans))
        return -EFAULT;

    std::vector<uint8_t> bytes(count);
    ssize_t result;
    do {
        result = ::read(static_cast<int>(fd), bytes.data(), bytes.size());
    } while (result < 0 && errno == EINTR);
    if (result < 0)
        return -errno;
    write_spans(call.controller, spans, bytes.data(), result);
    return result;
}

int64_t LinuxService::write(Call &call)
{
    const auto [fd, address, count] = call.args;
    if (fd == STDIN_FILENO || !valid_fd(fd))
        return -EBADF;
    std::vector<MemorySpan> spans;
    if (!space_.translate(address, count, Access::read, spans))
        return -EFAULT;

    std::vector<uint8_t> bytes(count);
    size_t offset = 0;
    for (const auto &span : spans) {
        call.controller.read_physical(span.address, bytes.data() + offset, span.size);
        offset += span.size;
    }
    ssize_t result;
    do {
        result = ::write(static_cast<int>(fd), bytes.data(), bytes.size());
    } while (result < 0 && errno == EINTR);
    return result < 0 ? -errno : result;
}

int64_t LinuxService::fstat(Call &call)
{
    const auto fd = call.args[0];
    if (!valid_fd(fd))
        return -EBADF;
    // RV64 Linux wire struct consumed by libgloss _conv_stat. Offsets checked
    // against the newlib disassembly and pk/frontend.h (M1 reference).
    std::array<uint8_t, 128> data{};
    set_le(data.data() + 16, 0020000 | 0600, 4); // st_mode: character device
    set_le(data.data() + 20, 1, 4);              // st_nlink
    set_le(data.data() + 56, 1024, 4);           // st_blksize of the reference PTY
    std::vector<MemorySpan> spans;
    if (!space_.translate(call.args[1], data.size(), Access::write, spans))
        return -EFAULT;
    write_spans(call.controller, spans, data.data(), data.size());
    return 0;
}

int64_t LinuxService::gettimeofday(Call &call)
{
    // pk/syscall.c uses a pair of RV64 longs. zfase derives them from UCLK,
    // whose count excludes time the core spends parked in M-mode.
    std::array<uint8_t, 16> data{};
    set_le(data.data(), call.cycles / frequency_, 8);
    set_le(data.data() + 8, (call.cycles % frequency_) * 1000000 / frequency_, 8);
    std::vector<MemorySpan> spans;
    if (!space_.translate(call.args[0], data.size(), Access::write, spans))
        return -EFAULT;
    write_spans(call.controller, spans, data.data(), data.size());
    return 0;
}

int64_t LinuxService::brk(Call &call)
{
    // pk/mmap.c and libgloss _sbrk: return the current break for brk(0)
    // and on a rejected request. This runtime pre-maps the whole heap.
    const auto requested = call.args[0];
    if (requested >= space_.heap_begin() && requested <= space_.heap_end())
        heap_cursor_ = requested;
    return heap_cursor_;
}

std::optional<int> LinuxService::handle(Controller &controller, uint64_t cycles, EventRow &row)
{
    using Handler = int64_t (LinuxService::*)(Call &);
    struct Spec {
        uint64_t number;
        const char *name;
        unsigned argc;
        Handler handler;
        bool io = false;
    };
    static const Spec calls[] = {
        {57, "close", 1, &LinuxService::close},
        {63, "read", 3, &LinuxService::read, true},
        {64, "write", 3, &LinuxService::write, true},
        {80, "fstat", 2, &LinuxService::fstat},
        {93, "exit", 1, nullptr}, // Terminating call in pk/syscall.c.
        {169, "gettimeofday", 2, &LinuxService::gettimeofday},
        {214, "brk", 1, &LinuxService::brk},
    };

    // Linux/newlib ABI. pk/handlers.c reads a7 plus a0-a5, and returns via a0.
    // Only registers used by the selected service are read here.
    row.id = controller.read_register(a7);
    const auto spec = std::find_if(std::begin(calls), std::end(calls),
                                   [&](const Spec &candidate) { return candidate.number == row.id; });
    Call call{controller, cycles};
    int64_t result = -ENOSYS; // pk/syscall.c do_syscall fallback.
    if (spec != std::end(calls)) {
        row.name = spec->name;
        for (unsigned i = 0; i < spec->argc; ++i) {
            call.args[i] = controller.read_register(a0 + i);
            row.args[i] = call.args[i];
        }
        if (spec->handler == nullptr)
            return static_cast<int>(call.args[0] & 0xff);
        result = (this->*spec->handler)(call);
        if (spec->io) {
            row.io_requested = call.args[2];
            row.io_transferred = std::max<int64_t>(0, result);
        }
    }
    row.result = result;
    controller.write_register(a0, static_cast<uint64_t>(result));
    return std::nullopt;
}

namespace {
void probe_parked_counters(Controller &controller)
{
    constexpr uint16_t scratch = 5;
    const auto saved = controller.read_register(scratch);
    const auto read_csr = [&controller](uint32_t csr) {
        controller.inject((csr << 20) | (2u << 12) | (scratch << 7) | 0x73);
        return controller.read_register(scratch);
    };
    const auto window = [&](unsigned clock_reads, unsigned nops) {
        const auto start = controller.cycles();
        const auto user = controller.user_cycles();
        const auto cycle = read_csr(0xb00);
        const auto instret = read_csr(0xb02);
        for (unsigned i = 0; i < clock_reads; ++i)
            controller.cycles();
        for (unsigned i = 0; i < nops; ++i)
            controller.inject(0x13); // nop
        const auto retired_delta = read_csr(0xb02) - instret;
        const auto cycle_delta = read_csr(0xb00) - cycle;
        const auto user_delta = controller.user_cycles() - user;
        const auto total_delta = controller.cycles() - start;
        std::cerr << "counter_probe clock_reads=" << clock_reads << " nops=" << nops
                  << " clk=" << total_delta << " uclk=" << user_delta
                  << " mcycle=" << cycle_delta << " minstret=" << retired_delta << '\n';
    };
    window(0, 0);
    window(32, 0);
    window(0, 32);
    controller.write_register(scratch, saved);
}
}

int run(Controller &controller, AddressSpace &space, Service &service, Csv &trace,
        bool user_cycle, bool vm_trap_csrs, bool counter_probe, bool measure_window,
        RunTiming *timing, bool check_registers)
{
    auto start = Clock::now();
    const auto load_start = timing ? raw_ns() : 0;
    controller.halt();
    space.upload(controller);
    for (uint16_t reg = 1; reg <= 31; ++reg)
        controller.write_register(reg, reg == 2 ? space.initial_sp() : 0);
    if (user_cycle) {
        controller.inject(0x3060e073); // csrsi mcounteren, 1
        controller.inject(0x1060e073); // csrsi scounteren, 1
    }
    if (counter_probe || measure_window) {
        controller.inject(0x3062e073); // csrsi mcounteren, 5
        controller.inject(0x1062e073); // csrsi scounteren, 5
    }
    controller.set_address_space(space.root());
    controller.flush_translation();
    controller.synchronize_instructions();
    const auto baseline = controller.user_cycles();
    controller.resume(space.entry());
    const auto run_start = timing ? raw_ns() : 0;
    EventRow boot{"boot", 0, "elf", space.entry()};
    boot.cycles = baseline;
    trace.event(boot, Clock::now() - start);

    const auto snapshot = [&controller] {
        std::array<uint64_t, 32> registers{};
        for (uint16_t reg = 1; reg < registers.size(); ++reg)
            if (reg != 10)
                registers[reg] = controller.read_register(reg);
        return registers;
    };
    std::optional<uint64_t> measurement_start;
    for (;;) {
        controller.begin_next();
        const auto trap = controller.next();
        const auto next_received = controller.service_stamp();
        start = Clock::now();
        if (trap.core != 0 || trap.cause != 8) {
            trace.event({"trap", trap.cause, "unexpected", trap.pc}, Clock::now() - start);
            if (vm_trap_csrs && trap.core == 0) {
                const auto read_csr = [&controller](uint32_t csr) {
                    constexpr uint16_t scratch = 5;
                    controller.inject((csr << 20) | (2u << 12) | (scratch << 7) | 0x73);
                    return controller.read_register(scratch);
                };
                const auto mcause = read_csr(0x342);
                const auto mepc = read_csr(0x341);
                const auto mtval = read_csr(0x343);
                std::ostringstream record;
                record << "vm_trap mcause=" << mcause << " mepc=0x" << std::hex << mepc
                       << " mtval=0x" << mtval << " event_cause=" << std::dec
                       << unsigned(trap.cause) << " event_pc=0x" << std::hex << trap.pc
                       << " event_detail=0x" << trap.detail;
                std::cerr << record.str() << '\n';
                controller.halt();
                return 125;
            }
            std::ostringstream error;
            error << "unexpected trap core=" << unsigned(trap.core)
                  << " cause=" << unsigned(trap.cause) << " pc=0x" << std::hex << trap.pc
                  << " detail=0x" << trap.detail;
            throw std::runtime_error(error.str());
        }
        if (measure_window) {
            const auto syscall = controller.read_register(17);
            if (syscall == 0x5a20) {
                if (measurement_start)
                    throw std::runtime_error("duplicate measurement start");
                measurement_start = controller.user_cycles();
                controller.resume(trap.pc + 4);
                continue;
            }
            if (syscall == 0x5a21) {
                const auto end = controller.user_cycles();
                if (!measurement_start)
                    throw std::runtime_error("measurement end without start");
                const auto address = controller.read_register(10);
                controller.halt();
                std::array<uint8_t, 24> data{};
                std::vector<MemorySpan> spans;
                if (!space.translate(address, data.size(), Access::read, spans) || spans.size() != 1)
                    throw std::runtime_error("invalid measurement result address");
                controller.read_physical(spans.front().address, data.data(), data.size(), false);
                std::cerr << "measure_window uclk=" << end - *measurement_start
                          << " mcycle=" << get_le(data.data() + 8, 8) - get_le(data.data(), 8)
                          << " result=" << get_le(data.data() + 16, 8) << '\n';
                measurement_start.reset();
                controller.resume(trap.pc + 4);
                continue;
            }
        }
        if (counter_probe) {
            probe_parked_counters(controller);
            counter_probe = false;
        }
        const auto cycles = controller.user_cycles() - baseline;
        EventRow row{"syscall", 0, "unimplemented", trap.pc};
        row.cycles = cycles;
        const auto before = check_registers ? snapshot() : std::array<uint64_t, 32>{};
        const auto service_begin = controller.service_stamp();
        std::optional<int> exit;
        if (space.handle_vm_syscall(controller)) {
            row.name = "vm_remap";
            row.id = 0x5a17;
        } else {
            exit = service.handle(controller, cycles, row);
        }
        const auto service_end = controller.service_stamp();
        if (check_registers && before != snapshot())
            throw std::runtime_error("integer register changed across syscall " + std::to_string(row.id));
        if (exit) {
            controller.halt();
            if (timing) {
                timing->run_ns = raw_ns() - run_start;
                timing->load_ns = run_start - load_start;
                timing->user_cycles = cycles;
                timing->complete = true;
            }
        }
        else
            controller.resume(trap.pc + 4);
        controller.record_service(row.name, row.id, next_received, service_begin, service_end,
                                  controller.service_stamp());
        trace.event(row, Clock::now() - start);
        if (exit)
            return *exit;
    }
}

}
