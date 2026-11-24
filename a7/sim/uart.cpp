#include "Va7_run.h"
#include "bench.hpp"

#include <cerrno>
#include <csignal>
#include <cstdlib>
#include <cstdio>
#include <deque>
#include <fcntl.h>
#include <fstream>
#include <string>
#include <termios.h>
#include <unistd.h>

static volatile std::sig_atomic_t stop_sim = 0;
static void stop_handler(int) { stop_sim = 1; }

class UartBench {
public:
    Bench<Va7_run> bench;
    Va7_run& dut = bench.dut;
    std::deque<uint8_t> tx, rx;
    explicit UartBench(int clocks_per_bit) : bit_cycles(clocks_per_bit) {}

    void tick() {
        drive();
        bench.tick();
        capture();
        if (dut.boot_fault || dut.fase_fault)
            throw std::runtime_error("processor fault at cycle " + std::to_string(bench.cycles));
    }

private:
    const int bit_cycles;
    int tx_bit_ = -1, tx_rem_ = 0, rx_bit_ = -1, rx_rem_ = 0;
    uint8_t tx_byte_ = 0, rx_byte_ = 0;
    bool last_line_ = true;

    void drive() {
        if (tx_rem_) { --tx_rem_; return; }
        if (tx_bit_ < 0) {
            dut.uart_rx = 1;
            if (tx.empty()) return;
            tx_byte_ = tx.front();
            tx.pop_front();
            tx_bit_ = 0;
        }
        dut.uart_rx = tx_bit_ == 0 ? 0 : tx_bit_ <= 8 ? ((tx_byte_ >> (tx_bit_ - 1)) & 1) : 1;
        tx_rem_ = bit_cycles - 1;
        if (++tx_bit_ == 11) tx_bit_ = -1;
    }

    void capture() {
        const bool line = dut.uart_tx;
        if (rx_bit_ < 0) {
            if (last_line_ && !line) {
                rx_bit_ = 0;
                rx_rem_ = bit_cycles + bit_cycles / 2 - 1;
                rx_byte_ = 0;
            }
        } else if (rx_rem_) {
            --rx_rem_;
        } else if (rx_bit_ < 8) {
            rx_byte_ |= line << rx_bit_++;
            rx_rem_ = bit_cycles - 1;
        } else {
            if (!line) throw std::runtime_error("UART response stop bit");
            rx.push_back(rx_byte_);
            rx_bit_ = -1;
        }
        last_line_ = line;
    }
};

int main(int argc, char** argv) {
    Verilated::commandArgs(argc, argv);
    try {
        if (argc != 3 || std::string(argv[1]) != "--pty-file")
            throw std::runtime_error("usage: Va7_run --pty-file PATH");
        const char* divisor = std::getenv("A7_UART_BIT_CYCLES");
        int bit_cycles = divisor ? std::stoi(divisor) : 108;
        if (bit_cycles != 108 && bit_cycles != 12)
            throw std::runtime_error("unexpected UART bit period");
        UartBench sim(bit_cycles);
        sim.dut.uart_rx = 1;
        sim.bench.reset();
        for (unsigned i = 0; !(sim.dut.ctrl_status & 0x80); ++i) {
            if (i > 100000) throw std::runtime_error("controller did not initialize");
            sim.tick();
        }
        int fd = posix_openpt(O_RDWR | O_NOCTTY | O_NONBLOCK);
        if (fd < 0 || grantpt(fd) || unlockpt(fd))
            throw std::runtime_error("PTY allocation failed");
        const char* pty_name = ptsname(fd);
        if (!pty_name) throw std::runtime_error("PTY lookup failed");
        int slave = open(pty_name, O_RDWR | O_NOCTTY);
        termios settings{};
        if (slave < 0 || tcgetattr(slave, &settings))
            throw std::runtime_error("PTY termios failed");
        cfmakeraw(&settings);
        if (tcsetattr(slave, TCSANOW, &settings))
            throw std::runtime_error("PTY raw mode failed");
        std::ofstream(argv[2]) << pty_name << '\n';
        std::signal(SIGTERM, stop_handler);
        std::signal(SIGINT, stop_handler);
        std::printf("BP RTL UART ready at cycle %llu, %d clocks per bit\n",
                    static_cast<unsigned long long>(sim.bench.cycles), bit_cycles);
        std::fflush(stdout);
        uint64_t request_bytes = 0, reply_bytes = 0;
        while (!stop_sim) {
            if (sim.bench.cycles % 256 == 0) {
                uint8_t bytes[512];
                ssize_t count = read(fd, bytes, sizeof(bytes));
                if (count < 0 && errno != EAGAIN && errno != EINTR)
                    throw std::runtime_error("PTY read failed");
                if (count > 0) request_bytes += count;
                for (ssize_t i = 0; i < count; ++i) sim.tx.push_back(bytes[i]);
            }
            sim.tick();
            while (!sim.rx.empty()) {
                const uint8_t byte = sim.rx.front();
                if (write(fd, &byte, 1) != 1) break;
                sim.rx.pop_front();
                ++reply_bytes;
            }
        }
        std::printf("BP RTL UART stopped at cycle %llu, request bytes %llu, reply bytes %llu\n",
                    static_cast<unsigned long long>(sim.bench.cycles),
                    static_cast<unsigned long long>(request_bytes),
                    static_cast<unsigned long long>(reply_bytes));
        close(slave);
        close(fd);
    } catch (const std::exception& error) {
        std::fprintf(stderr, "FAIL %s\n", error.what());
        return 1;
    }
}
