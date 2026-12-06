#include "fase/controller.hpp"
#include "link/pcie.hpp"
#include "trace/csv.hpp"

#include <algorithm>
#include <array>
#include <csignal>
#include <iostream>
#include <random>
#include <sched.h>
#include <stdexcept>
#include <string_view>
#include <system_error>
#include <time.h>

namespace {
using namespace zfase;
using namespace std::chrono_literals;

// First page beyond the baseline runtime's 16 MiB physical allocation window.
constexpr uint64_t scratch = 0x81000000;
constexpr std::array<size_t, 10> sizes{8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096};
constexpr int warmups = 10;
constexpr int repetitions = 200;
constexpr auto timeout = 5s;
enum class Path { bar_sleep, bar_spin, dma, abi, clk };
enum class Direction { write, read };

struct Sample {
    Path path;
    Direction direction;
    size_t size;
    int trial;
    uint64_t ns;
};

uint64_t now_ns()
{
    timespec now{};
    if (clock_gettime(CLOCK_MONOTONIC_RAW, &now) != 0)
        throw std::system_error(errno, std::generic_category(), "clock_gettime");
    return uint64_t{1000000000} * now.tv_sec + now.tv_nsec;
}

const char *name(Path path)
{
    switch (path) {
    case Path::bar_sleep: return "BAR-sleep";
    case Path::bar_spin: return "BAR-spin";
    case Path::dma: return "XDMA";
    case Path::clk: return "CLK";
    case Path::abi: return "BAR-ABI";
    }
    throw std::logic_error("unknown path");
}

void probe_mcycle(Pcie &pcie)
{
    Csv trace("");
    Controller controller(pcie, trace, PageMode::segmented, timeout);
    pcie.set_poll_mode(PollMode::spin);
    controller.halt();
    const auto mcycle = [&] {
        controller.inject(0xb0002573); // csrr a0, mcycle
        return controller.read_register(10);
    };
    std::cout << "parked_CLK_probes,mcycle_delta,clk_delta,uclk_delta\n";
    for (int count : {0, 1, 16, 128}) {
        const auto before = mcycle();
        const auto user_before = controller.user_cycles();
        const auto clock_before = controller.cycles();
        for (int i = 0; i < count; ++i)
            controller.cycles();
        const auto clock_after = controller.cycles();
        const auto user_after = controller.user_cycles();
        const auto after = mcycle();
        std::cout << count << ',' << after - before << ','
                  << clock_after - clock_before << ',' << user_after - user_before << '\n';
    }
}

void measure(Pcie &pcie, bool all_polls, PollMode poll,
             const std::optional<unsigned> seed, bool e52, bool bar_only)
{
    Csv trace("");
    Controller controller(pcie, trace, PageMode::segmented, timeout);
    pcie.set_poll_mode(poll);
    controller.halt();
    alignas(page_size) std::array<uint8_t, page_size> expected{}, actual{};
    std::vector<Sample> samples;
    samples.reserve(sizes.size() * 6 * repetitions + repetitions);

    const auto write = [&](bool dma, size_t size) {
        if (dma)
            pcie.write_dma(scratch, expected.data(), size, Clock::now() + timeout);
        else
            controller.write_physical(scratch, expected.data(), size, false);
    };
    const auto read = [&](bool dma, size_t size) {
        if (dma)
            pcie.read_dma(scratch, actual.data(), size, Clock::now() + timeout);
        else
            controller.read_physical(scratch, actual.data(), size, false);
    };

    std::vector<Sample> order;
    for (auto path : {Path::bar_sleep, Path::bar_spin, Path::dma}) {
        const auto mode = path == Path::bar_spin ? PollMode::spin : PollMode::sleep;
        if ((bar_only && path == Path::dma) ||
            (path != Path::dma && !all_polls && poll != mode))
            continue;
        for (auto direction : {Direction::write, Direction::read}) {
            for (auto size : sizes) {
                if (e52 && size != page_size)
                    continue;
                for (int trial = -warmups; trial < (e52 ? 10 : repetitions); ++trial)
                    order.push_back({path, direction, size, trial, 0});
            }
        }
    }
    if (seed) {
        std::mt19937 random(*seed);
        const auto measurement = std::stable_partition(order.begin(), order.end(),
                                                        [](Sample row) { return row.trial < 0; });
        std::shuffle(order.begin(), measurement, random);
        std::shuffle(measurement, order.end(), random);
    }
    for (const auto &[path, direction, size, trial, unused] : order) {
        const bool dma = path == Path::dma;
        const auto mode = path == Path::bar_spin ? PollMode::spin : PollMode::sleep;
        pcie.set_poll_mode(dma ? poll : mode);
        for (size_t i = 0; i < size; ++i)
            expected[i] = static_cast<uint8_t>(i + (i >> 8) + trial);
        std::fill_n(actual.begin(), size, 0);
        uint64_t start, end;
        try {
            if (direction == Direction::write) {
                start = now_ns();
                write(dma, size);
                end = now_ns();
                read(!dma && !bar_only, size);
            } else {
                write(!dma && !bar_only, size);
                start = now_ns();
                read(dma, size);
                end = now_ns();
            }
            const auto mismatch = std::mismatch(expected.begin(), expected.begin() + size,
                                                actual.begin());
            if (mismatch.first != expected.begin() + size)
                throw std::runtime_error("data mismatch at byte " +
                                         std::to_string(mismatch.first - expected.begin()));
        } catch (const std::exception &error) {
            throw std::runtime_error(std::string(name(path)) + " " +
                (direction == Direction::write ? "write " : "read ") +
                std::to_string(size) + " B trial " + std::to_string(trial) + ": " +
                error.what());
        }
        if (trial >= 0)
            samples.push_back({path, direction, size, trial, end - start});
    }

    pcie.set_poll_mode(poll);
    if (e52) {
        for (int trial = 0; trial < 30; ++trial) {
            const auto start = now_ns();
            controller.cycles();
            samples.push_back({Path::clk, Direction::read, 0, trial, now_ns() - start});
        }
    }

    for (int trial = -warmups; !e52 && trial < repetitions; ++trial) {
        const auto deadline = Clock::now() + timeout;
        const auto start = now_ns();
        const auto abi = pcie.read_abi(deadline);
        const auto end = now_ns();
        if (abi != 0x46533333)
            throw std::runtime_error("BAR ABI changed during run");
        if (trial >= 0)
            samples.push_back({Path::abi, Direction::read, 4, trial, end - start});
    }

    std::cout.exceptions(std::ios::badbit | std::ios::failbit);
    std::cout << "path,direction,size_bytes,trial,latency_ns\n";
    for (const auto &sample : samples)
        std::cout << name(sample.path) << ','
                  << (sample.direction == Direction::write ? "write" : "read") << ','
                  << sample.size << ',' << sample.trial << ',' << sample.ns << '\n';
    std::cout.flush();
}
}

int main(int argc, char **argv)
{
    std::signal(SIGPIPE, SIG_IGN);
    try {
        constexpr const char *usage = "taskset -c CPU a15-curve [--poll sleep|spin] [--shuffle SEED | --e52 | --probe-mcycle] [--bar-only] "
            "(--pcie-sim SOCKET | --pcie BAR H2C C2H) > raw.csv";
        if (argc == 2 && std::string_view(argv[1]) == "--help") {
            std::cout << usage << '\n';
            return 0;
        }
        int i = 1;
        auto poll = PollMode::sleep;
        bool all_polls = true;
        bool e52 = false;
        bool mcycle = false;
        bool bar_only = false;
        std::optional<unsigned> seed;
        while (i < argc) {
            const std::string_view option(argv[i]);
            if (option == "--poll" && i + 1 < argc) {
                all_polls = false;
                poll = parse_poll_mode(argv[++i]);
            } else if (option == "--shuffle" && i + 1 < argc) {
                const std::string value(argv[++i]);
                size_t parsed = 0;
                const auto number = std::stoul(value, &parsed);
                if (parsed != value.size() || number > UINT32_MAX)
                    throw std::invalid_argument("invalid shuffle seed");
                seed = number;
            } else if (option == "--e52") {
                e52 = true;
            } else if (option == "--probe-mcycle") {
                mcycle = true;
            } else if (option == "--bar-only") {
                bar_only = true;
            } else {
                break;
            }
            ++i;
        }
        if ((bar_only && !e52 && !mcycle) || (seed && e52))
            throw std::invalid_argument(usage);
        if (e52) {
            all_polls = false;
            poll = PollMode::spin;
        }
        std::unique_ptr<Pcie> pcie;
        cpu_set_t affinity;
        if (sched_getaffinity(0, sizeof(affinity), &affinity) != 0 || CPU_COUNT(&affinity) != 1)
            throw std::runtime_error("bind to one CPU with taskset");
        if (argc - i == 2 && std::string_view(argv[i]) == "--pcie-sim")
            pcie = std::make_unique<Pcie>(argv[i + 1], timeout, !bar_only);
        else if (argc - i == 4 && std::string_view(argv[i]) == "--pcie")
            pcie = std::make_unique<Pcie>(argv[i + 1], argv[i + 2], argv[i + 3], timeout, !bar_only);
        else
            throw std::invalid_argument(usage);
        if (mcycle)
            probe_mcycle(*pcie);
        else
            measure(*pcie, all_polls, poll, seed, e52, bar_only);
    } catch (const std::exception &error) {
        std::cerr << "a15-curve: " << error.what() << '\n';
        return 1;
    }
}
