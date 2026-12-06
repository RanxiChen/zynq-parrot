#pragma once

#include <cstddef>
#include <cstdint>
#include <string>
#include <vector>

namespace zfase {

uint64_t raw_ns();

struct CommandRow {
    const char *kind;
    const char *name;
    uint64_t call;
    uint64_t tx_bytes = 0;
    uint64_t rx_bytes = 0;
    uint64_t start = 0;
    uint64_t sent = 0;
    uint64_t first = 0;
    uint64_t end = 0;
    uint64_t tx_polls = 0;
    uint64_t rx_polls = 0;
};

class CommandTrace {
public:
    explicit CommandTrace(std::string path, std::size_t capacity = 1 << 20);
    bool enabled() const { return !path_.empty(); }
    void record(const CommandRow &row);
    void flush() const;

private:
    std::string path_;
    std::vector<CommandRow> rows_;
    uint64_t dropped_ = 0;
};

}
