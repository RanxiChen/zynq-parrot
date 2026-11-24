#include "Va7_run.h"
#include "Va7_run___024root.h"
#include "bench.hpp"

#include <array>
#include <cstdio>
#include <cstring>
#include <poll.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <unistd.h>

namespace {
class BarBench {
public:
    Bench<Va7_run> bench;
    Va7_run& dut = bench.dut;

    void tick() {
        bench.tick();
        if (dut.boot_fault || dut.fase_fault)
            throw std::runtime_error("processor fault at cycle " + std::to_string(bench.cycles));
        if (bench.cycles % 500000 != 0) return;
        const auto& core = *dut.rootp;
        const auto phase = core.a7_run__DOT__system__DOT__core__DOT__core__DOT__processor__DOT__u__DOT__unicore__DOT__unicore_lite__DOT__core_minimal__DOT__be__DOT__fase__DOT__phase_r;
        const auto pc = core.a7_run__DOT__system__DOT__core__DOT__core__DOT__processor__DOT__u__DOT__unicore__DOT__unicore_lite__DOT__core_minimal__DOT__be__DOT__director__DOT__npc_reg__DOT__dff__DOT__data_r;
        std::printf("cycle=%llu phase=%u npc=%llx received BAR writes=%llu\n",
                    static_cast<unsigned long long>(bench.cycles), unsigned(phase),
                    static_cast<unsigned long long>(pc), static_cast<unsigned long long>(writes_));
        std::fflush(stdout);
    }

    uint32_t read(uint32_t addr) {
        dut.s_axi_araddr = addr;
        dut.s_axi_arvalid = 1;
        do { dut.eval(); if (dut.s_axi_arready) break; tick(); } while (true);
        tick();
        dut.s_axi_arvalid = 0;
        while (!dut.s_axi_rvalid) tick();
        if (dut.s_axi_rresp) throw std::runtime_error("AXI-Lite BAR read error");
        uint32_t value = dut.s_axi_rdata;
        dut.s_axi_rready = 1;
        tick();
        dut.s_axi_rready = 0;
        return value;
    }

    void write(uint32_t addr, uint32_t data) {
        dut.s_axi_awaddr = addr;
        dut.s_axi_wdata = data;
        dut.s_axi_wstrb = 15;
        dut.s_axi_awvalid = 1;
        dut.s_axi_wvalid = 1;
        while (dut.s_axi_awvalid || dut.s_axi_wvalid) {
            dut.eval();
            bool address = dut.s_axi_awready;
            bool payload = dut.s_axi_wready;
            tick();
            if (address) dut.s_axi_awvalid = 0;
            if (payload) dut.s_axi_wvalid = 0;
        }
        while (!dut.s_axi_bvalid) tick();
        if (dut.s_axi_bresp) throw std::runtime_error("AXI-Lite BAR write error");
        dut.s_axi_bready = 1;
        tick();
        dut.s_axi_bready = 0;
        ++writes_;
    }

private:
    uint64_t writes_ = 0;
};
}

int main(int argc, char** argv) {
    Verilated::commandArgs(argc, argv);
    try {
        if (argc != 2) throw std::runtime_error("usage: Va7_run MODEL_SOCKET");
        sockaddr_un address{};
        address.sun_family = AF_UNIX;
        if (std::strlen(argv[1]) >= sizeof(address.sun_path))
            throw std::runtime_error("model socket path too long");
        std::strcpy(address.sun_path, argv[1]);
        int server = socket(AF_UNIX, SOCK_STREAM, 0);
        if (server < 0 || bind(server, reinterpret_cast<sockaddr*>(&address), sizeof(address)) ||
            listen(server, 1))
            throw std::runtime_error("model socket setup failed");
        BarBench sim;
        sim.bench.reset();
        while (!(sim.read(0x34) & 8)) {
            if (sim.bench.cycles > 100000) throw std::runtime_error("controller did not initialize");
        }
        int client = accept(server, nullptr, nullptr);
        if (client < 0) throw std::runtime_error("accept failed");
        close(server);
        pollfd poll_rx{client, POLLIN, 0};
        while (true) {
            if (poll(&poll_rx, 1, 0) <= 0) {
                for (int i = 0; i < 128; ++i) sim.tick();
                continue;
            }
            std::array<uint32_t, 3> frame{};
            const ssize_t size = recv(client, frame.data(), sizeof(frame), MSG_WAITALL);
            if (size == 0) break;
            if (size != sizeof(frame)) throw std::runtime_error("incomplete PCIe model frame");
            uint32_t reply = 0;
            switch (frame[0]) {
                case 0: reply = sim.read(frame[1]); break;
                case 1: sim.write(frame[1], frame[2]); break;
                default: throw std::runtime_error("unexpected XDMA page operation");
            }
            if (send(client, &reply, sizeof(reply), MSG_NOSIGNAL) != sizeof(reply))
                throw std::runtime_error("failed to write BAR model reply");
        }
        close(client);
        std::puts("PASS BAR model used only AXI-Lite command and reply transfers");
    } catch (const std::exception& error) {
        std::fprintf(stderr, "FAIL %s\n", error.what());
        return 1;
    }
}
