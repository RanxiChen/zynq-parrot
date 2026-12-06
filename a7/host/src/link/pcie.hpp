#pragma once

#include "link/link.hpp"

#include <memory>
#include <string>

namespace zfase {

enum class PollMode { sleep, spin };
PollMode parse_poll_mode(const std::string &value);

class Pcie final : public Link {
public:
    Pcie(const std::string &model_socket, std::chrono::milliseconds timeout, bool dma_pages = true);
    Pcie(const std::string &bar, const std::string &h2c, const std::string &c2h,
         std::chrono::milliseconds timeout, bool dma_pages = true);
    ~Pcie() override;

    void send(const uint8_t *data, size_t size, Deadline deadline) override;
    void receive(uint8_t *data, size_t size, Deadline deadline) override;
    bool read_page(uint64_t address, uint8_t *data, Deadline deadline) override;
    bool write_page(uint64_t address, const uint8_t *data, Deadline deadline) override;

    void set_poll_mode(PollMode mode) { poll_mode_ = mode; }
    uint32_t read_abi(Deadline deadline);
    // Benchmark entry points. The buffer must be page aligned.
    void read_dma(uint64_t address, uint8_t *data, size_t size, Deadline deadline);
    void write_dma(uint64_t address, const uint8_t *data, size_t size, Deadline deadline);

private:
    class Device;
    class ModelDevice;
    class DriverDevice;
    std::unique_ptr<Device> device_;
    bool dma_pages_;

    PollMode poll_mode_ = PollMode::sleep;

    void check_ready(Deadline deadline);
    uint32_t queued(uint32_t offset, Deadline deadline);
};

}
