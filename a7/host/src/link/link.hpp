#pragma once

#include <chrono>
#include <cstddef>
#include <cstdint>

#include "trace/commands.hpp"

namespace zfase {

using Clock = std::chrono::steady_clock;
using Deadline = Clock::time_point;
constexpr size_t page_size = 4096;

class Link {
public:
    void observe(CommandRow *row) { observation_ = row; }
    virtual ~Link() = default;
    virtual void send(const uint8_t *data, size_t size, Deadline deadline) = 0;
    virtual void receive(uint8_t *data, size_t size, Deadline deadline) = 0;

    virtual bool read_page(uint64_t, uint8_t *, Deadline) { return false; }
    virtual bool write_page(uint64_t, const uint8_t *, Deadline) { return false; }

protected:
    CommandRow *observation_ = nullptr;
};

}
