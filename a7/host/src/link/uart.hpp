#pragma once

#include "link/link.hpp"
#include <string>

namespace zfase {

class Uart final : public Link {
public:
    explicit Uart(const std::string &path);
    ~Uart() override;
    Uart(const Uart &) = delete;
    Uart &operator=(const Uart &) = delete;

    void send(const uint8_t *data, size_t size, Deadline deadline) override;
    void receive(uint8_t *data, size_t size, Deadline deadline) override;

private:
    int fd_;
};

}
