#pragma once

#include "link/link.hpp"

#include <algorithm>
#include <cerrno>
#include <climits>
#include <poll.h>
#include <stdexcept>
#include <string>
#include <system_error>

namespace zfase {

inline void wait_fd(int fd, short events, Deadline deadline, const char *label)
{
    pollfd entry{fd, events, 0};
    while (Clock::now() < deadline) {
        const auto ms = std::chrono::ceil<std::chrono::milliseconds>(deadline - Clock::now()).count();
        const int result = poll(&entry, 1, std::clamp<int64_t>(ms, 0, INT_MAX));
        if (result < 0 && errno != EINTR)
            throw std::system_error(errno, std::generic_category(), std::string("poll ") + label);
        if (result > 0 && (entry.revents & events))
            return;
        if (result > 0 && (entry.revents & (POLLERR | POLLHUP | POLLNVAL)))
            throw std::runtime_error(std::string(label) + " disconnected");
    }
    throw std::runtime_error(std::string(label) + " timeout");
}

}
