#include "link/uart.hpp"

#include "link/fd_wait.hpp"

#include <cerrno>
#include <fcntl.h>
#include <stdexcept>
#include <system_error>
#include <sys/ioctl.h>
#include <termios.h>
#include <unistd.h>

namespace zfase {

Uart::Uart(const std::string &path)
    : fd_(open(path.c_str(), O_RDWR | O_NOCTTY | O_NONBLOCK | O_CLOEXEC))
{
    if (fd_ < 0)
        throw std::system_error(errno, std::generic_category(), "open " + path);

    termios options{};
    if (ioctl(fd_, TIOCEXCL) == 0 && tcgetattr(fd_, &options) == 0) {
        cfmakeraw(&options);
        options.c_cflag |= CLOCAL | CREAD;
        options.c_cflag &= ~CRTSCTS;
        if (cfsetispeed(&options, B460800) == 0 && cfsetospeed(&options, B460800) == 0 &&
            tcsetattr(fd_, TCSANOW, &options) == 0 && tcflush(fd_, TCIFLUSH) == 0)
            return;
    }
    const int error = errno;
    close(fd_);
    throw std::system_error(error, std::generic_category(), "configure " + path);
}

Uart::~Uart()
{
    close(fd_);
}

void Uart::send(const uint8_t *data, size_t size, Deadline deadline)
{
    while (size != 0) {
        wait_fd(fd_, POLLOUT, deadline, "UART");
        const auto done = write(fd_, data, size);
        if (done < 0 && (errno == EINTR || errno == EAGAIN))
            continue;
        if (done <= 0)
            throw std::system_error(done == 0 ? EIO : errno, std::generic_category(), "write UART");
        size -= done;
        data += done;
    }
}

void Uart::receive(uint8_t *data, size_t size, Deadline deadline)
{
    while (size != 0) {
        wait_fd(fd_, POLLIN, deadline, "UART");
        const auto done = read(fd_, data, size);
        if (done < 0 && (errno == EINTR || errno == EAGAIN))
            continue;
        if (done <= 0)
            throw std::system_error(done == 0 ? EIO : errno, std::generic_category(), "read UART");
        if (observation_ && observation_->first == 0)
            observation_->first = raw_ns();
        size -= done;
        data += done;
    }
}
}
