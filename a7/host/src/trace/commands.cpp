#include "trace/commands.hpp"

#include <fstream>
#include <stdexcept>
#include <time.h>
#include <utility>

namespace zfase {

uint64_t raw_ns()
{
    timespec value{};
    if (clock_gettime(CLOCK_MONOTONIC_RAW, &value) != 0)
        throw std::runtime_error("CLOCK_MONOTONIC_RAW failed");
    return uint64_t(value.tv_sec) * 1000000000 + value.tv_nsec;
}

CommandTrace::CommandTrace(std::string path, std::size_t capacity) : path_(std::move(path))
{
    if (enabled())
        rows_.reserve(capacity);
}

void CommandTrace::record(const CommandRow &row)
{
    if (rows_.size() < rows_.capacity())
        rows_.push_back(row);
    else
        ++dropped_;
}

void CommandTrace::flush() const
{
    if (!enabled())
        return;
    std::ofstream out(path_);
    out.exceptions(std::ios::failbit | std::ios::badbit);
    out << "kind,name,call,tx_bytes,rx_bytes,start_ns,sent_ns,first_ns,end_ns,tx_polls,rx_polls\n";
    for (const auto &row : rows_) {
        out << row.kind << ',' << row.name << ',';
        if (row.call)
            out << row.call;
        else
            out << "boot";
        out << ',' << row.tx_bytes << ',' << row.rx_bytes << ',' << row.start
            << ',' << row.sent << ',' << row.first << ',' << row.end
            << ',' << row.tx_polls << ',' << row.rx_polls << '\n';
    }
    out << "summary,dropped,boot," << dropped_ << ",0,0,0,0,0,0,0\n";
    out.close();
}

}
