#pragma once

#include "link/link.hpp"

#include <array>
#include <fstream>
#include <optional>
#include <string>
#include <vector>

namespace zfase {

struct EventRow {
    const char *kind;
    uint64_t id;
    const char *name;
    uint64_t pc = 0;
    std::optional<int64_t> result{};
    std::optional<uint64_t> cycles{};
    std::array<std::optional<uint64_t>, 3> args{};
    std::optional<uint64_t> io_requested{};
    std::optional<uint64_t> io_transferred{};
};

class Csv {
public:
    explicit Csv(const std::string &path);
    void transfer(const char *name, size_t tx, size_t rx);
    void event(const EventRow &row, Clock::duration duration);

private:
    struct Operation {
        const char *name;
        size_t count;
    };

    std::ofstream output_;
    bool enabled_;
    size_t tx_ = 0;
    size_t rx_ = 0;
    size_t trips_ = 0;
    std::vector<Operation> operations_;
};

}
