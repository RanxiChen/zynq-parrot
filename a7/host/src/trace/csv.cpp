#include "trace/csv.hpp"

#include <stdexcept>
#include <string_view>

namespace zfase {

Csv::Csv(const std::string &path) : enabled_(!path.empty())
{
    if (!enabled_)
        return;
    output_.open(path);
    if (!output_)
        throw std::runtime_error("cannot open CSV " + path);
    output_.exceptions(std::ios::badbit | std::ios::failbit);
    output_ << "kind,id,name,count,tx_bytes,rx_bytes,total_ns,min_ns,max_ns,"
               "pc,result,commands,round_trips,target_cycles,a0,a1,a2,requested_io_bytes,"
               "returned_io_bytes\n";
}

void Csv::transfer(const char *name, size_t tx, size_t rx)
{
    if (!enabled_)
        return;
    tx_ += tx;
    rx_ += rx;
    ++trips_;
    if (!operations_.empty() && std::string_view(operations_.back().name) == name)
        ++operations_.back().count;
    else
        operations_.push_back({name, 1});
}

void Csv::event(const EventRow &row, Clock::duration duration)
{
    if (!enabled_)
        return;
    const auto ns = std::chrono::duration_cast<std::chrono::nanoseconds>(duration).count();
    output_ << row.kind << ',' << row.id << ',' << row.name << ",1," << tx_ << ',' << rx_
            << ',' << ns << ',' << ns << ',' << ns << ',' << row.pc;
    const auto column = [this](auto value) {
        output_ << ',';
        if (value)
            output_ << *value;
    };
    column(row.result);
    output_ << ',';
    for (size_t i = 0; i < operations_.size(); ++i) {
        if (i != 0)
            output_ << ' ';
        const auto &operation = operations_[i];
        output_ << operation.name;
        if (operation.count > 1)
            output_ << '*' << operation.count;
    }
    output_ << ',' << trips_;
    column(row.cycles);
    for (auto value : row.args)
        column(value);
    column(row.io_requested);
    column(row.io_transferred);
    output_ << '\n' << std::flush;
    tx_ = rx_ = trips_ = 0;
    operations_.clear();
}

}
