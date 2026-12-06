#pragma once

#include <cstddef>
#include <cstdint>
#include <vector>

namespace zfase {

inline uint64_t get_le(const uint8_t *bytes, size_t size)
{
    uint64_t value = 0;
    for (size_t i = 0; i < size; ++i)
        value |= uint64_t{bytes[i]} << (8 * i);
    return value;
}

inline void set_le(uint8_t *out, uint64_t value, size_t size)
{
    for (size_t i = 0; i < size; ++i)
        out[i] = static_cast<uint8_t>(value >> (8 * i));
}

inline void append_le(std::vector<uint8_t> &out, uint64_t value, size_t size)
{
    const auto offset = out.size();
    out.resize(offset + size);
    set_le(out.data() + offset, value, size);
}

}
