#pragma once

#include <cstdint>
#include <stdexcept>
#include <unordered_map>

template <typename Top>
class Bench {
public:
    Top dut;
    uint64_t cycles = 0;

    void reset() {
        // BP synchronizes async_reset_i. Check assertions once its clocked reset has propagated.
        Verilated::assertOn(false);
        dut.reset = 1;
        dut.memory_ready = 0;
        for (int i = 0; i < 48; ++i) tick();
        Verilated::assertOn(true);
        dut.reset = 0;
        for (int i = 0; i < 10; ++i) tick();
        dut.memory_ready = 1;
        dut.eval();
    }

    void tick() {
        dut.clk = 0;
        dut.eval();
        dut.rt_clk = (cycles >> 2) & 1;
        dut.m_axi_awready = !write_.active && !response_ && (cycles % 7 != 1);
        dut.m_axi_wready = write_.active && (cycles % 5 != 1);
        dut.m_axi_bvalid = response_;
        dut.m_axi_bid = response_id_;
        dut.m_axi_bresp = 0;
        dut.m_axi_arready = !read_.active && (cycles % 7 != 2);
        if (read_.active && !read_valid_ && cycles >= read_after_)
            read_valid_ = true;
        dut.m_axi_rvalid = read_valid_;
        dut.m_axi_rdata = 0;
        if (read_valid_) {
            const auto it = mem_.find(read_.addr >> 3);
            dut.m_axi_rdata = it == mem_.end() ? 0 : it->second;
        }
        dut.m_axi_rid = read_.id;
        dut.m_axi_rlast = read_.remaining == 1;
        dut.m_axi_rresp = 0;
        dut.m_axil_awready = 0;
        dut.m_axil_wready = 0;
        dut.m_axil_bresp = 3;
        dut.m_axil_bvalid = 0;
        dut.m_axil_arready = 0;
        dut.m_axil_rdata = 0;
        dut.m_axil_rresp = 3;
        dut.m_axil_rvalid = 0;
        dut.eval();

        if (dut.reset) {
            write_ = {};
            read_ = {};
            response_ = read_valid_ = false;
        } else {
            if (dut.m_axil_arvalid || dut.m_axil_awvalid)
                throw std::runtime_error("unexpected outbound AXI-Lite address " +
                                         std::to_string(dut.m_axil_arvalid ? dut.m_axil_araddr
                                                                             : dut.m_axil_awaddr));
            if (dut.m_axi_bvalid && dut.m_axi_bready)
                response_ = false;
            if (dut.m_axi_wvalid && dut.m_axi_wready) {
                auto& word = mem_[write_.addr >> 3];
                for (unsigned byte = 0; byte < 8; ++byte) {
                    if ((dut.m_axi_wstrb >> byte) & 1) {
                        const uint64_t mask = uint64_t(0xff) << (8 * byte);
                        word = (word & ~mask) | (dut.m_axi_wdata & mask);
                    }
                }
                if (bool(dut.m_axi_wlast) != (write_.remaining == 1))
                    throw std::runtime_error("incorrect AXI WLAST");
                if (--write_.remaining == 0) {
                    write_.active = false;
                    response_ = true;
                    response_id_ = write_.id;
                }
                write_.addr += write_.stride;
            }
            if (dut.m_axi_awvalid && dut.m_axi_awready)
                write_ = burst(dut.m_axi_awaddr, dut.m_axi_awlen, dut.m_axi_awsize,
                               dut.m_axi_awburst, dut.m_axi_awid);
            if (dut.m_axi_rvalid && dut.m_axi_rready) {
                read_valid_ = false;
                read_.addr += read_.stride;
                if (--read_.remaining == 0)
                    read_.active = false;
                read_after_ = cycles + 1 + cycles % 3;
            }
            if (dut.m_axi_arvalid && dut.m_axi_arready) {
                read_ = burst(dut.m_axi_araddr, dut.m_axi_arlen, dut.m_axi_arsize,
                              dut.m_axi_arburst, dut.m_axi_arid);
                read_after_ = cycles + 13 + cycles % 25;
            }
        }
        dut.clk = 1;
        dut.eval();
        ++cycles;
        Verilated::timeInc(1);
    }

private:
    struct Burst {
        bool active;
        uint64_t addr;
        unsigned remaining, stride, id;
    };
    Burst write_{}, read_{};
    bool response_ = false, read_valid_ = false;
    unsigned response_id_ = 0;
    uint64_t read_after_ = 0;
    std::unordered_map<uint64_t, uint64_t> mem_;

    static Burst burst(uint64_t addr, unsigned len, unsigned size, unsigned kind, unsigned id) {
        if (addr < 0x80000000ull || addr >= 0x100000000ull)
            throw std::runtime_error("unexpected DDR address " + std::to_string(addr));
        if (size > 3 || (kind != 1 && len != 0) || (addr & ((1u << size) - 1)))
            throw std::runtime_error("unsupported AXI burst");
        return {true, addr, len + 1, 1u << size, id};
    }
};
