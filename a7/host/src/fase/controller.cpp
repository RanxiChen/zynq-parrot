#include "fase/controller.hpp"

#include "bytes.hpp"
#include "trace/csv.hpp"

#include <algorithm>
#include <stdexcept>
#include <string>

namespace zfase {
namespace {
constexpr size_t segment_size = page_size / 8;
constexpr uint8_t core = 0;
constexpr uint16_t address_reg = 5;
constexpr uint16_t data_reg = 6;

constexpr uint32_t load_word = 0x0002b303;  // ld x6, 0(x5)
constexpr uint32_t store_word = 0x0062b023; // sd x6, 0(x5)
constexpr uint32_t fence_rw = 0x0330000f;
constexpr uint32_t write_satp = 0x18029073; // csrw satp, x5
constexpr uint32_t sfence_vma = 0x12000073; // sfence.vma x0, x0
constexpr uint32_t fence_i = 0x0000100f;

std::vector<uint8_t> page_frame(uint8_t op, uint64_t address)
{
    std::vector<uint8_t> frame{op, core};
    append_le(frame, address / page_size, 5);
    return frame;
}

uint8_t segmented(uint8_t base, uint64_t address)
{
    return base | ((address % page_size / segment_size) << 5);
}
}

Controller::Controller(Link &link, Csv &trace, PageMode pages,
                       std::chrono::milliseconds timeout, std::chrono::milliseconds next_timeout)
    : link_(link), trace_(trace), pages_(pages), timeout_(timeout),
      next_timeout_(next_timeout.count() == 0 ? timeout : next_timeout)
{}

const char *Controller::name(Op op)
{
    switch (op) {
    case Op::next: return "NEXT";
    case Op::halt: return "HALT";
    case Op::mmu: return "MMU";
    case Op::redir: return "REDIR";
    case Op::ftlb: return "FTLB";
    case Op::synci: return "SYNCI";
    case Op::regrd: return "REGRD";
    case Op::regwt: return "REGWT";
    case Op::memrd: return "MEMRD";
    case Op::memwt: return "MEMWT";
    case Op::pgrd: return "PGRD";
    case Op::pgwt: return "PGWT";
    case Op::inst: return "INST";
    case Op::clk: return "CLK";
    case Op::uclk: return "UCLK";
    case Op::pgzero: return "PGZERO";
    }
    throw std::logic_error("invalid command");
}

std::vector<uint8_t> Controller::exchange(Op op, std::vector<uint8_t> frame, size_t reply_size)
{
    const auto deadline = Clock::now() + (op == Op::next ? next_timeout_ : timeout_);
    std::vector<uint8_t> reply(reply_size + 1);
    CommandRow record{"command", commands_ ? name(op) : "", call_, frame.size(), reply.size()};
    if (time_commands_) {
        record.start = raw_ns();
        link_.observe(&record);
    }
    try {
        link_.send(frame.data(), frame.size(), deadline);
        record.sent = command_stamp();
        link_.receive(reply.data(), reply.size(), deadline);
        if (commands_) {
            record.end = command_stamp();
            link_.observe(nullptr);
            commands_->record(record);
        }
        if (reply.front() != frame.front())
            throw std::runtime_error("expected ACK " + std::to_string(frame.front()) +
                                     ", got " + std::to_string(reply.front()));
    } catch (const std::exception &error) {
        link_.observe(nullptr);
        throw std::runtime_error(std::string(name(op)) + ": " + error.what());
    }
    trace_.transfer(name(op), frame.size(), reply.size());
    return reply;
}

void Controller::record_service(const char *name, uint64_t number, uint64_t next,
                                uint64_t begin, uint64_t end, uint64_t resume)
{
    if (services_)
        services_->record({"syscall", name, call_, number, 0, next, begin, end, resume});
}

bool Controller::read_page(uint64_t address, uint8_t *data)
{
    const auto start = command_stamp();
    if (!link_.read_page(address, data, Clock::now() + timeout_))
        return false;
    if (commands_)
        commands_->record({"dma", "XDMA_C2H", call_, 0, page_size, start, 0, 0, command_stamp()});
    return true;
}

bool Controller::write_page(uint64_t address, const uint8_t *data)
{
    const auto start = command_stamp();
    if (!link_.write_page(address, data, Clock::now() + timeout_))
        return false;
    if (commands_)
        commands_->record({"dma", "XDMA_H2C", call_, page_size, 0, start, 0, 0, command_stamp()});
    return true;
}

void Controller::halt()
{
    exchange(Op::halt, {uint8_t(Op::halt), core});
}

void Controller::set_address_space(uint64_t root)
{
    if (primitive()) {
        const auto original = read_register(address_reg);
        write_register(address_reg, (uint64_t{8} << 60) | (root / page_size));
        inject(write_satp);
        write_register(address_reg, original);
        return;
    }
    std::vector<uint8_t> frame{uint8_t(Op::mmu), core, 0, 0};
    append_le(frame, root / page_size, 5);
    exchange(Op::mmu, std::move(frame));
}

void Controller::flush_translation()
{
    if (primitive())
        inject(sfence_vma);
    else
        exchange(Op::ftlb, {uint8_t(Op::ftlb), core});
}

void Controller::synchronize_instructions()
{
    if (primitive())
        inject(fence_i);
    else
        exchange(Op::synci, {uint8_t(Op::synci), core});
}

void Controller::resume(uint64_t pc)
{
    std::vector<uint8_t> frame{uint8_t(Op::redir), core};
    append_le(frame, pc, 6);
    exchange(Op::redir, std::move(frame));
}

Trap Controller::next()
{
    const auto data = exchange(Op::next, {uint8_t(Op::next)}, 14);
    return {data[1], data[2], get_le(data.data() + 3, 6), get_le(data.data() + 9, 6)};
}

void Controller::inject(uint32_t instruction)
{
    std::vector<uint8_t> frame{uint8_t(Op::inst), core};
    append_le(frame, instruction, 4);
    exchange(Op::inst, std::move(frame));
}

uint64_t Controller::cycles()
{
    const auto data = exchange(Op::clk, {uint8_t(Op::clk)}, 8);
    return get_le(data.data() + 1, 8);
}

uint64_t Controller::user_cycles()
{
    const auto data = exchange(Op::uclk, {uint8_t(Op::uclk), core}, 8);
    return get_le(data.data() + 1, 8);
}

uint64_t Controller::read_register(uint16_t reg)
{
    std::vector<uint8_t> frame{uint8_t(Op::regrd), core};
    append_le(frame, reg, 2);
    const auto data = exchange(Op::regrd, std::move(frame), 8);
    return get_le(data.data() + 1, 8);
}

void Controller::write_register(uint16_t reg, uint64_t value)
{
    std::vector<uint8_t> frame{uint8_t(Op::regwt), core};
    append_le(frame, reg, 2);
    append_le(frame, value, 8);
    exchange(Op::regwt, std::move(frame));
}

std::array<uint8_t, 8> Controller::read_word(uint64_t address)
{
    if (primitive()) {
        write_register(address_reg, address);
        inject(load_word);
        inject(fence_rw);
        std::array<uint8_t, 8> data{};
        set_le(data.data(), read_register(data_reg), data.size());
        return data;
    }
    std::vector<uint8_t> frame{uint8_t(Op::memrd), core};
    append_le(frame, address, 6);
    const auto reply = exchange(Op::memrd, std::move(frame), 8);
    std::array<uint8_t, 8> data{};
    std::copy_n(reply.begin() + 1, data.size(), data.begin());
    return data;
}

void Controller::write_word(uint64_t address, const uint8_t *data)
{
    if (primitive()) {
        write_register(address_reg, address);
        write_register(data_reg, get_le(data, 8));
        inject(store_word);
        inject(fence_rw);
        return;
    }
    std::vector<uint8_t> frame{uint8_t(Op::memwt), core};
    append_le(frame, address, 6);
    frame.insert(frame.end(), data, data + 8);
    exchange(Op::memwt, std::move(frame));
}

void Controller::write_segment(uint64_t address, const uint8_t *data)
{
    auto frame = page_frame(segmented(uint8_t(Op::pgwt), address), address);
    frame.insert(frame.end(), data, data + segment_size);
    exchange(Op::pgwt, std::move(frame));
}

void Controller::install_page(uint64_t address, const std::array<uint8_t, page_size> &page)
{
    if (pages_ == PageMode::words || primitive()) {
        write_physical(address, page.data(), page.size());
        return;
    }
    if (write_page(address, page.data())) {
        trace_.transfer("XDMA_H2C", page_size, 0);
        return;
    }

    std::array<bool, page_size / segment_size> nonzero{};
    for (size_t i = 0; i < nonzero.size(); ++i) {
        const auto *start = page.data() + i * segment_size;
        nonzero[i] = std::any_of(start, start + segment_size, [](uint8_t b) { return b != 0; });
    }
    if (std::find(nonzero.begin(), nonzero.end(), false) != nonzero.end())
        exchange(Op::pgzero, page_frame(uint8_t(Op::pgzero), address));
    for (size_t i = 0; i < nonzero.size(); ++i) {
        if (nonzero[i])
            write_segment(address + i * segment_size, page.data() + i * segment_size);
    }
}

void Controller::read_physical(uint64_t address, uint8_t *data, size_t size, bool allow_dma)
{
    // A failed transport exchange invalidates the session.
    bool borrowed = false;
    uint64_t saved_address = 0, saved_data = 0;
    while (size != 0) {
        size_t done;
        if (allow_dma && dma_page_mode() && address % page_size == 0 && size >= page_size &&
            read_page(address, data)) {
            done = page_size;
            trace_.transfer("XDMA_C2H", 0, done);
        } else if (pages_ == PageMode::segmented && address % segment_size == 0 && size >= segment_size) {
            const auto reply = exchange(Op::pgrd, page_frame(segmented(uint8_t(Op::pgrd), address),
                                                            address), segment_size);
            done = segment_size;
            std::copy_n(reply.data() + 1, done, data);
        } else {
            if (primitive() && !borrowed) {
                saved_address = read_register(address_reg);
                saved_data = read_register(data_reg);
                borrowed = true;
            }
            const size_t offset = address % 8;
            const auto word = read_word(address - offset);
            done = std::min(size, word.size() - offset);
            std::copy_n(word.data() + offset, done, data);
        }
        address += done;
        data += done;
        size -= done;
    }
    if (borrowed) {
        write_register(address_reg, saved_address);
        write_register(data_reg, saved_data);
    }
}

void Controller::write_physical(uint64_t address, const uint8_t *data, size_t size, bool allow_dma)
{
    // A failed transport exchange invalidates the session.
    bool borrowed = false;
    uint64_t saved_address = 0, saved_data = 0;
    while (size != 0) {
        size_t done;
        if (allow_dma && dma_page_mode() && address % page_size == 0 && size >= page_size &&
            write_page(address, data)) {
            done = page_size;
            trace_.transfer("XDMA_H2C", done, 0);
        } else if (pages_ == PageMode::segmented && address % segment_size == 0 && size >= segment_size) {
            done = segment_size;
            write_segment(address, data);
        } else {
            if (primitive() && !borrowed) {
                saved_address = read_register(address_reg);
                saved_data = read_register(data_reg);
                borrowed = true;
            }
            const size_t offset = address % 8;
            done = std::min(size, 8 - offset);
            if (offset == 0 && done == 8) {
                write_word(address, data);
            } else {
                auto word = read_word(address - offset);
                std::copy_n(data, done, word.data() + offset);
                write_word(address - offset, word.data());
            }
        }
        address += done;
        data += done;
        size -= done;
    }
    if (borrowed) {
        write_register(address_reg, saved_address);
        write_register(data_reg, saved_data);
    }
}

}
