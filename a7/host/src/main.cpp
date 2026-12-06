#include "fase/controller.hpp"
#include "link/pcie.hpp"
#include "link/uart.hpp"
#include "service/runtime.hpp"
#include "trace/csv.hpp"

#include <array>
#include <charconv>
#include <csignal>
#include <fstream>
#include <iostream>
#include <memory>
#include <stdexcept>
#include <string_view>

namespace {

constexpr uint64_t max_timeout_ms = 24 * 60 * 60 * 1000;

struct Options {
    std::string uart;
    std::string pcie_socket;
    std::array<std::string, 3> pcie_devices;
    std::string csv;
    std::string command_csv;
    std::string count_csv;
    std::string syscall_csv;
    std::string wall_csv;
    size_t trace_capacity = 1 << 20;
    bool check_registers = false;
    zfase::PollMode poll = zfase::PollMode::spin;
    zfase::PageMode pages = zfase::PageMode::segmented;
    bool dma_pages = true;
    bool user_cycle = false;
    bool measure_window = false;
    bool counter_probe = false;
    bool vm_trap_csrs = false;
    zfase::VmOptions vm;
    uint64_t frequency = 50000000;
    std::chrono::milliseconds timeout{120000};
    std::chrono::milliseconds next_timeout{0};
    std::vector<std::string> argv;
};

uint64_t number(std::string_view text, uint64_t max, const char *option)
{
    uint64_t value = 0;
    const auto result = std::from_chars(text.data(), text.data() + text.size(), value);
    if (result.ec != std::errc{} || result.ptr != text.data() + text.size() ||
        value == 0 || value > max)
        throw std::invalid_argument(std::string("invalid ") + option);
    return value;
}

Options options(int argc, char **argv)
{
    Options out;
    int i = 1;
    for (; i < argc; ++i) {
        const std::string_view option(argv[i]);
        if (option == "--") {
            ++i;
            break;
        }
        if (option.empty() || option.front() != '-')
            break;
        if (option == "--vm-sparse") {
            out.vm.sparse = true;
            continue;
        }
        if (option == "--vm-superpages") {
            out.vm.superpages = true;
            continue;
        }
        if (option == "--vm-clear-ad") {
            out.vm.clear_ad = true;
            continue;
        }
        if (option == "--vm-reserved-nonleaf") {
            out.vm.nonleaf_bits |= uint64_t{1} << 60;
            continue;
        }
        if (option == "--vm-trap-csrs") {
            out.vm_trap_csrs = true;
            continue;
        }
        if (option == "--measure-window") {
            out.measure_window = true;
            continue;
        }
        if (option == "--probe-counters") {
            out.counter_probe = true;
            continue;
        }
        if (option == "--check-registers") {
            out.check_registers = true;
            continue;
        }
        if (option == "--enable-user-cycle") {
            out.user_cycle = true;
            continue;
        }
        if (option == "--no-dma-pages") {
            out.dma_pages = false;
            continue;
        }
        if (option == "--page-words" || option == "--primitive" || option == "--primitive-paired") {
            auto mode = zfase::PageMode::words;
            if (option == "--primitive")
                mode = zfase::PageMode::primitive;
            if (option == "--primitive-paired")
                mode = zfase::PageMode::primitive_paired;
            if (out.pages != zfase::PageMode::segmented && out.pages != mode)
                throw std::invalid_argument("memory mode options are mutually exclusive");
            out.pages = mode;
            continue;
        }
        if (++i == argc)
            throw std::invalid_argument("missing value for " + std::string(option));
        if (option == "--vm-nonleaf-adu") {
            const std::string_view bit(argv[i]);
            if (bit == "a")
                out.vm.nonleaf_bits |= uint64_t{1} << 6;
            else if (bit == "d")
                out.vm.nonleaf_bits |= uint64_t{1} << 7;
            else if (bit == "u")
                out.vm.nonleaf_bits |= uint64_t{1} << 4;
            else
                throw std::invalid_argument("--vm-nonleaf-adu requires a, d or u");
        } else if (option == "--vm-remap") {
            const std::string_view value(argv[i]);
            if (value == "fence")
                out.vm.remap = zfase::VmRemap::fence;
            else if (value == "no-fence")
                out.vm.remap = zfase::VmRemap::no_fence;
            else
                throw std::invalid_argument("--vm-remap requires fence or no-fence");
        } else if (option == "--vm-text" || option == "--vm-data" ||
            option == "--vm-heap" || option == "--vm-stack") {
            const std::string_view value(argv[i]);
            if (value.size() != 1 || !((value[0] >= '0' && value[0] <= '9') ||
                                       (value[0] >= 'a' && value[0] <= 'f')))
                throw std::invalid_argument("VM permissions must be one lowercase hex digit");
            const auto bits = value[0] <= '9' ? value[0] - '0' : value[0] - 'a' + 10;
            if (option == "--vm-text")
                out.vm.text_permissions = bits;
            else if (option == "--vm-data")
                out.vm.data_permissions = bits;
            else if (option == "--vm-heap")
                out.vm.heap_permissions = bits;
            else
                out.vm.stack_permissions = bits;
        } else if (option == "--uart")
            out.uart = argv[i];
        else if (option == "--pcie-sim")
            out.pcie_socket = argv[i];
        else if (option == "--pcie") {
            if (i + 2 >= argc)
                throw std::invalid_argument("--pcie requires BAR, H2C and C2H paths");
            out.pcie_devices[0] = argv[i++];
            out.pcie_devices[1] = argv[i++];
            out.pcie_devices[2] = argv[i];
        } else if (option == "--stack-kib") {
            const auto kib = number(argv[i], 4096, "--stack-kib");
            if (kib < 64 || kib % 4 != 0)
                throw std::invalid_argument("--stack-kib needs a page-aligned size of at least 64 KiB");
            out.vm.stack_bytes = kib * 1024;
        } else if (option == "--poll")
            out.poll = zfase::parse_poll_mode(argv[i]);
        else if (option == "--wall-time")
            out.wall_csv = argv[i];
        else if (option == "--trace-syscalls")
            out.syscall_csv = argv[i];
        else if (option == "--count-commands")
            out.count_csv = argv[i];
        else if (option == "--trace-capacity")
            out.trace_capacity = number(argv[i], 1 << 23, "--trace-capacity");
        else if (option == "--trace-commands")
            out.command_csv = argv[i];
        else if (option == "--csv")
            out.csv = argv[i];
        else if (option == "--hz")
            out.frequency = number(argv[i], 1000000000000, "--hz");
        else if (option == "--timeout-ms")
            out.timeout = std::chrono::milliseconds(number(argv[i], max_timeout_ms, "--timeout-ms"));
        else if (option == "--next-timeout-ms")
            out.next_timeout = std::chrono::milliseconds(number(argv[i], max_timeout_ms, "--next-timeout-ms"));
        else
            throw std::invalid_argument("unknown option " + std::string(option));
    }
    for (; i < argc; ++i)
        out.argv.emplace_back(argv[i]);
    const int links = !out.uart.empty() + !out.pcie_socket.empty() + !out.pcie_devices[0].empty();
    if (links != 1 || out.argv.empty())
        throw std::invalid_argument("one transport and an ELF are required");
    if (!out.count_csv.empty() &&
        (!out.command_csv.empty() || !out.syscall_csv.empty() || !out.wall_csv.empty() ||
         out.counter_probe || out.measure_window || out.check_registers))
        throw std::invalid_argument("--count-commands requires a separate run without measurement or diagnostic options");
    return out;
}

void usage(std::ostream &out)
{
    out << "Usage: zfase (--uart PTY | --pcie-sim SOCKET | --pcie BAR H2C C2H) "
           "[--poll sleep|spin] [--trace-commands FILE] [--trace-capacity ROWS] [--trace-syscalls FILE] [--count-commands FILE] [--wall-time FILE] [--check-registers] [--csv FILE] [--hz HZ] [--timeout-ms MS] [--next-timeout-ms MS] [--page-words | --primitive | --primitive-paired] [--stack-kib KIB] [--no-dma-pages] [--enable-user-cycle] [--probe-counters] [--measure-window] [--vm-trap-csrs] [--vm-remap fence|no-fence] [--vm-sparse] [--vm-superpages] [--vm-clear-ad] [--vm-reserved-nonleaf] [--vm-nonleaf-adu a|d|u] ELF [ARGS...]\n";
}

}

int main(int argc, char **argv)
{
    if (argc == 2 && std::string_view(argv[1]) == "--help") {
        usage(std::cout);
        return 0;
    }
    std::signal(SIGPIPE, SIG_IGN);
    try {
        const auto settings = options(argc, argv);
        zfase::AddressSpace space(settings.argv.front(), settings.argv, settings.vm);
        zfase::LinuxService service(space, settings.frequency);
        std::unique_ptr<zfase::Link> link;
        if (!settings.uart.empty())
            link = std::make_unique<zfase::Uart>(settings.uart);
        else if (!settings.pcie_socket.empty())
            link = std::make_unique<zfase::Pcie>(settings.pcie_socket, settings.timeout,
                                                 settings.dma_pages);
        else
            link = std::make_unique<zfase::Pcie>(settings.pcie_devices[0], settings.pcie_devices[1],
                                                 settings.pcie_devices[2], settings.timeout,
                                                 settings.dma_pages);
        if (auto *pcie = dynamic_cast<zfase::Pcie *>(link.get()))
            pcie->set_poll_mode(settings.poll);
        zfase::Csv trace(settings.csv);
        zfase::Controller controller(*link, trace, settings.pages, settings.timeout,
                                     settings.next_timeout);
        const bool count_only = !settings.count_csv.empty();
        zfase::CommandTrace commands(count_only ? settings.count_csv : settings.command_csv,
                                     settings.trace_capacity);
        zfase::CommandTrace services(settings.syscall_csv);
        controller.observe(commands, services, count_only);
        zfase::RunTiming timing;
        int status;
        try {
            status = zfase::run(controller, space, service, trace, settings.user_cycle,
                                settings.vm_trap_csrs, settings.counter_probe, settings.measure_window,
                                settings.wall_csv.empty() ? nullptr : &timing,
                                settings.check_registers);
        } catch (...) {
            commands.flush();
            services.flush();
            throw;
        }
        commands.flush();
        services.flush();
        if (timing.complete) {
            std::ofstream wall(settings.wall_csv);
            wall.exceptions(std::ios::failbit | std::ios::badbit);
            wall << "load_ns,run_ns,total_ns,uclk,exit_status\n"
                 << timing.load_ns << ',' << timing.run_ns << ','
                 << timing.load_ns + timing.run_ns << ',' << timing.user_cycles << ',' << status << '\n';
            wall.close();
        }
        return status;
    } catch (const std::invalid_argument &error) {
        std::cerr << "zfase: " << error.what() << '\n';
        usage(std::cerr);
    } catch (const std::exception &error) {
        std::cerr << "zfase: " << error.what() << '\n';
    }
    return 125;
}
