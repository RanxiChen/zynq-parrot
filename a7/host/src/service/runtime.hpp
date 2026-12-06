#pragma once

#include "service/address_space.hpp"

#include <array>
#include <cstdint>
#include <optional>

namespace zfase {

class Controller;
class Csv;
struct EventRow;

class Service {
public:
    virtual ~Service() = default;
    virtual std::optional<int> handle(Controller &controller, uint64_t cycles, EventRow &row) = 0;
};

class LinuxService final : public Service {
public:
    LinuxService(const AddressSpace &space, uint64_t frequency);
    std::optional<int> handle(Controller &controller, uint64_t cycles, EventRow &row) override;

private:
    struct Call {
        Controller &controller;
        uint64_t cycles;
        std::array<uint64_t, 3> args{};
    };

    const AddressSpace &space_;
    uint64_t frequency_;
    uint64_t heap_cursor_;
    std::array<bool, 3> open_{true, true, true};

    bool valid_fd(uint64_t fd) const;
    int64_t close(Call &call);
    int64_t read(Call &call);
    int64_t write(Call &call);
    int64_t fstat(Call &call);
    int64_t gettimeofday(Call &call);
    int64_t brk(Call &call);
};

struct RunTiming {
    uint64_t load_ns = 0;
    uint64_t run_ns = 0;
    uint64_t user_cycles = 0;
    bool complete = false;
};

int run(Controller &controller, AddressSpace &space, Service &service, Csv &trace,
        bool user_cycle = false, bool vm_trap_csrs = false, bool counter_probe = false,
        bool measure_window = false, RunTiming *timing = nullptr, bool check_registers = false);

}
