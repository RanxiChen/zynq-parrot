#pragma once

#include "link/link.hpp"

#include <array>
#include <chrono>
#include <vector>

namespace zfase {

class Csv;

struct Trap {
    uint8_t core;
    uint8_t cause;
    uint64_t pc;
    uint64_t detail;
};

enum class PageMode { segmented, words, primitive, primitive_paired };

class Controller {
public:
    Controller(Link &link, Csv &trace, PageMode pages, std::chrono::milliseconds timeout,
               std::chrono::milliseconds next_timeout = std::chrono::milliseconds{0});

    void observe(CommandTrace &commands, CommandTrace &services, bool count_only)
    {
        commands_ = commands.enabled() ? &commands : nullptr;
        services_ = services.enabled() ? &services : (count_only ? nullptr : commands_);
        time_commands_ = commands_ && !count_only;
    }
    void begin_next() { if (commands_ || services_) ++call_; }
    uint64_t service_stamp() const { return services_ ? raw_ns() : 0; }
    void record_service(const char *name, uint64_t number, uint64_t next, uint64_t begin,
                        uint64_t end, uint64_t resume);
    void halt();
    void set_address_space(uint64_t root);
    void flush_translation();
    void synchronize_instructions();
    void resume(uint64_t pc);
    Trap next();
    uint64_t cycles();
    void inject(uint32_t instruction);
    uint64_t user_cycles();
    uint64_t read_register(uint16_t reg);
    void write_register(uint16_t reg, uint64_t value);
    void install_page(uint64_t address, const std::array<uint8_t, page_size> &page);
    void read_physical(uint64_t address, uint8_t *data, size_t size, bool allow_dma = true);
    void write_physical(uint64_t address, const uint8_t *data, size_t size, bool allow_dma = true);

private:
    // Existing FASE opcodes from Host 84c1ef3:src/htp.hpp. Page segment
    // selection uses the high three bits, as in serial/serialfpga.cpp.
    enum class Op : uint8_t {
        next = 0, halt = 1, mmu = 3, redir = 4, ftlb = 5, synci = 7,
        regrd = 8, regwt = 9, memrd = 10, memwt = 11, pgrd = 12, pgwt = 14,
        clk = 16, uclk = 17, pgzero = 20, inst = 30,
    };

    bool primitive() const { return pages_ == PageMode::primitive || pages_ == PageMode::primitive_paired; }
    bool dma_page_mode() const { return pages_ == PageMode::segmented || pages_ == PageMode::primitive_paired; }
    bool read_page(uint64_t address, uint8_t *data);
    bool write_page(uint64_t address, const uint8_t *data);
    uint64_t command_stamp() const { return time_commands_ ? raw_ns() : 0; }
    CommandTrace *commands_ = nullptr;
    CommandTrace *services_ = nullptr;
    bool time_commands_ = false;
    uint64_t call_ = 0;
    Link &link_;
    Csv &trace_;
    PageMode pages_;
    std::chrono::milliseconds timeout_;
    std::chrono::milliseconds next_timeout_;

    static const char *name(Op op);
    std::vector<uint8_t> exchange(Op op, std::vector<uint8_t> frame, size_t reply_size = 0);
    std::array<uint8_t, 8> read_word(uint64_t address);
    void write_word(uint64_t address, const uint8_t *data);
    void write_segment(uint64_t address, const uint8_t *data);
};

}
