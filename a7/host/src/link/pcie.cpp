#include "link/pcie.hpp"

#include "bytes.hpp"
#include "link/fd_wait.hpp"

#include <array>
#include <cstring>
#include <fcntl.h>
#include <optional>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <time.h>
#include <unistd.h>

namespace zfase {
namespace {
// Stage-1 ABI and offsets checked against 84c1ef3:src/pcie/pciefpga.cpp
// and fase_stage1_bar.v. The slot selects a count of 1 through 4 bytes.
constexpr uint32_t tx_count = 0x04;
constexpr uint32_t rx_count = 0x08;
constexpr uint32_t abi_id = 0x0c;
constexpr uint32_t tx_data = 0x10;
constexpr uint32_t rx_data = 0x20;
constexpr uint32_t status = 0x34;
constexpr uint32_t stage1_abi = 0x46533333;
constexpr uint32_t fifo_bytes = 512;
constexpr uint32_t ready = 8;
constexpr uint32_t status_mask = 15;

class File {
public:
    File(int fd, const std::string &label) : fd_(fd)
    {
        if (fd < 0)
            throw std::system_error(errno, std::generic_category(), label);
    }

    ~File() { close(fd_); }
    File(const File &) = delete;
    File &operator=(const File &) = delete;
    int get() const { return fd_; }

private:
    int fd_;
};

void poll_again(Deadline deadline, PollMode mode)
{
    if (Clock::now() >= deadline)
        throw std::runtime_error("PCIe FIFO timeout");
    const timespec delay{0, 20000};
    if (mode == PollMode::sleep)
        nanosleep(&delay, nullptr);
}

void check_page(uint64_t address)
{
    if (address < 0x80000000 || address >= 0x100000000ULL || address % page_size != 0)
        throw std::invalid_argument("XDMA requires an aligned page in KCU105 DDR");
}
}

class Pcie::Device {
public:
    virtual ~Device() = default;
    virtual uint32_t read32(uint32_t offset, Deadline deadline) = 0;
    virtual void write32(uint32_t offset, uint32_t value, Deadline deadline) = 0;
    virtual void read_dma(uint64_t address, uint8_t *data, size_t size, Deadline deadline) = 0;
    virtual void write_dma(uint64_t address, const uint8_t *data, size_t size, Deadline deadline) = 0;
};

class Pcie::DriverDevice final : public Pcie::Device {
public:
    DriverDevice(const std::string &path, const std::string &h2c, const std::string &c2h,
                 bool dma_pages)
    {
        if (dma_pages) {
            h2c_.emplace(open(h2c.c_str(), O_WRONLY | O_CLOEXEC), "open " + h2c);
            c2h_.emplace(open(c2h.c_str(), O_RDONLY | O_CLOEXEC), "open " + c2h);
        }
        const File bar(open(path.c_str(), O_RDWR | O_SYNC | O_CLOEXEC), "open " + path);
        void *mapping = mmap(nullptr, page_size, PROT_READ | PROT_WRITE, MAP_SHARED, bar.get(), 0);
        if (mapping == MAP_FAILED)
            throw std::system_error(errno, std::generic_category(), "map " + path);
        words_ = static_cast<volatile uint32_t *>(mapping);
    }

    ~DriverDevice() override
    {
        munmap(const_cast<uint32_t *>(words_), page_size);
    }

    uint32_t read32(uint32_t offset, Deadline) override
    {
        static_assert(__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__, "BAR words are little-endian");
        return words_[offset / sizeof(uint32_t)];
    }

    void write32(uint32_t offset, uint32_t value, Deadline) override
    {
        words_[offset / sizeof(uint32_t)] = value;
    }

    void read_dma(uint64_t address, uint8_t *data, size_t size, Deadline deadline) override
    {
        dma([&] { return pread(c2h_.value().get(), data, size, address); },
            size, deadline, "XDMA C2H");
    }

    void write_dma(uint64_t address, const uint8_t *data, size_t size, Deadline deadline) override
    {
        dma([&] { return pwrite(h2c_.value().get(), data, size, address); },
            size, deadline, "XDMA H2C");
    }

private:
    std::optional<File> h2c_;
    std::optional<File> c2h_;
    volatile uint32_t *words_ = nullptr;

    template<typename Transfer>
    static void dma(Transfer transfer, size_t size, Deadline deadline, const char *label)
    {
        // A blocking driver transfer is subject to the driver's own timeout.
        // The Host deadline bounds starting or retrying the request.
        while (Clock::now() < deadline) {
            const auto result = transfer();
            if (result == static_cast<ssize_t>(size))
                return;
            if (result >= 0)
                throw std::runtime_error(std::string(label) + " short transfer");
            if (errno != EINTR)
                throw std::system_error(errno, std::generic_category(), label);
        }
        throw std::runtime_error(std::string(label) + " timeout");
    }
};

class Pcie::ModelDevice final : public Pcie::Device {
public:
    explicit ModelDevice(const std::string &path)
        : socket_(socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0), "create PCIe model socket")
    {
        sockaddr_un address{};
        address.sun_family = AF_UNIX;
        if (path.size() >= sizeof(address.sun_path))
            throw std::invalid_argument("PCIe model socket path is too long");
        std::memcpy(address.sun_path, path.c_str(), path.size() + 1);
        if (connect(socket_.get(), reinterpret_cast<sockaddr *>(&address), sizeof(address)) != 0)
            throw std::system_error(errno, std::generic_category(), "connect " + path);
    }

    uint32_t read32(uint32_t offset, Deadline deadline) override
    {
        request(0, offset, 0, deadline);
        return response(deadline);
    }

    void write32(uint32_t offset, uint32_t value, Deadline deadline) override
    {
        request(1, offset, value, deadline);
        check_response(deadline);
    }

    void read_dma(uint64_t address, uint8_t *data, size_t size, Deadline deadline) override
    {
        request(2, address, size, deadline);
        input(data, size, deadline);
    }

    void write_dma(uint64_t address, const uint8_t *data, size_t size, Deadline deadline) override
    {
        request(3, address, size, deadline);
        output(data, size, deadline);
        check_response(deadline);
    }

private:
    File socket_;

    template<typename Transfer>
    void transfer(size_t size, short events, Deadline deadline, Transfer io)
    {
        for (size_t done = 0; done < size;) {
            wait_fd(socket_.get(), events, deadline, "PCIe model");
            const auto count = io(done, size - done);
            if (count < 0 && (errno == EINTR || errno == EAGAIN))
                continue;
            if (count <= 0)
                throw std::system_error(count == 0 ? EIO : errno, std::generic_category(),
                                        "PCIe model socket transfer");
            done += count;
        }
    }

    void output(const uint8_t *data, size_t size, Deadline deadline)
    {
        transfer(size, POLLOUT, deadline, [&](size_t done, size_t left) {
            return ::send(socket_.get(), data + done, left, MSG_DONTWAIT | MSG_NOSIGNAL);
        });
    }

    void input(uint8_t *data, size_t size, Deadline deadline)
    {
        transfer(size, POLLIN, deadline, [&](size_t done, size_t left) {
            return recv(socket_.get(), data + done, left, MSG_DONTWAIT);
        });
    }

    // Model envelope only, matching sim/fase_stage1/main.cpp. The enclosed
    // BAR register operations carry the same bytes as the driver backend.
    void request(uint32_t op, uint32_t address, uint32_t value, Deadline deadline)
    {
        std::array<uint8_t, 12> message{};
        set_le(message.data(), op, 4);
        set_le(message.data() + 4, address, 4);
        set_le(message.data() + 8, value, 4);
        output(message.data(), message.size(), deadline);
    }

    uint32_t response(Deadline deadline)
    {
        std::array<uint8_t, 4> bytes{};
        input(bytes.data(), bytes.size(), deadline);
        return get_le(bytes.data(), bytes.size());
    }

    void check_response(Deadline deadline)
    {
        if (response(deadline) != 0)
            throw std::runtime_error("PCIe model rejected the operation");
    }
};

Pcie::Pcie(const std::string &model_socket, std::chrono::milliseconds timeout, bool dma_pages)
    : device_(std::make_unique<ModelDevice>(model_socket)), dma_pages_(dma_pages)
{
    check_ready(Clock::now() + timeout);
}

Pcie::Pcie(const std::string &bar, const std::string &h2c, const std::string &c2h,
           std::chrono::milliseconds timeout, bool dma_pages)
    : device_(std::make_unique<DriverDevice>(bar, h2c, c2h, dma_pages)), dma_pages_(dma_pages)
{
    check_ready(Clock::now() + timeout);
}

Pcie::~Pcie() = default;

PollMode parse_poll_mode(const std::string &value)
{
    if (value == "sleep")
        return PollMode::sleep;
    if (value == "spin")
        return PollMode::spin;
    throw std::invalid_argument("--poll requires sleep or spin");
}

uint32_t Pcie::read_abi(Deadline deadline)
{
    return device_->read32(abi_id, deadline);
}

void Pcie::read_dma(uint64_t address, uint8_t *data, size_t size, Deadline deadline)
{
    check_page(address);
    if (size == 0 || size > page_size || reinterpret_cast<uintptr_t>(data) % page_size)
        throw std::invalid_argument("invalid benchmark DMA size or buffer alignment");
    device_->read_dma(address, data, size, deadline);
}

void Pcie::write_dma(uint64_t address, const uint8_t *data, size_t size, Deadline deadline)
{
    check_page(address);
    if (size == 0 || size > page_size || reinterpret_cast<uintptr_t>(data) % page_size)
        throw std::invalid_argument("invalid benchmark DMA size or buffer alignment");
    device_->write_dma(address, data, size, deadline);
}

void Pcie::check_ready(Deadline deadline)
{
    if (read_abi(deadline) != stage1_abi)
        throw std::runtime_error("expected stage-1 PCIe BAR ABI 0x46533333");
    if ((device_->read32(status, deadline) & status_mask) != ready ||
        queued(tx_count, deadline) != 0 || queued(rx_count, deadline) != 0)
        throw std::runtime_error("PCIe controller is not ready or has pending bytes");
}

uint32_t Pcie::queued(uint32_t offset, Deadline deadline)
{
    const auto pending = device_->read32(offset, deadline);
    if (pending > fifo_bytes)
        throw std::runtime_error("invalid PCIe FIFO byte count");
    return pending;
}

void Pcie::send(const uint8_t *data, size_t size, Deadline deadline)
{
    uint32_t space = 0;
    while (size != 0) {
        const auto count = std::min<size_t>(4, size);
        while (space < count) {
            if (observation_)
                ++observation_->tx_polls;
            space = fifo_bytes - queued(tx_count, deadline);
            if (space < count)
                poll_again(deadline, poll_mode_);
        }
        device_->write32(tx_data + 4 * (count - 1), get_le(data, count), deadline);
        space -= count;
        data += count;
        size -= count;
    }
}

void Pcie::receive(uint8_t *data, size_t size, Deadline deadline)
{
    uint32_t available = 0;
    while (size != 0) {
        const auto count = std::min<size_t>(4, size);
        while (available < count) {
            if (observation_)
                ++observation_->rx_polls;
            available = queued(rx_count, deadline);
            if (available < count)
                poll_again(deadline, poll_mode_);
        }
        set_le(data, device_->read32(rx_data + 4 * (count - 1), deadline), count);
        if (observation_ && observation_->first == 0)
            observation_->first = raw_ns();
        available -= count;
        data += count;
        size -= count;
    }
}

bool Pcie::read_page(uint64_t address, uint8_t *data, Deadline deadline)
{
    if (!dma_pages_)
        return false;
    check_page(address);
    alignas(page_size) std::array<uint8_t, page_size> page;
    device_->read_dma(address, page.data(), page.size(), deadline);
    std::copy(page.begin(), page.end(), data);
    return true;
}

bool Pcie::write_page(uint64_t address, const uint8_t *data, Deadline deadline)
{
    if (!dma_pages_)
        return false;
    check_page(address);
    alignas(page_size) std::array<uint8_t, page_size> page;
    std::copy_n(data, page.size(), page.begin());
    device_->write_dma(address, page.data(), page.size(), deadline);
    return true;
}
}
