#include <errno.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

_Alignas(4096) static uint8_t block[16384];

static int write_all(const uint8_t *data, size_t size)
{
    while (size) {
        const ssize_t count = write(STDOUT_FILENO, data, size);
        if (count < 0 && errno == EINTR)
            continue;
        if (count <= 0)
            return 1;
        data += count;
        size -= count;
    }
    return 0;
}

static int small_writes(unsigned long count)
{
    for (unsigned long i = 0; i < count; ++i) {
        const uint8_t byte = (uint8_t)(29 * i + 17);
        if (write_all(&byte, 1))
            return 43;
    }
    return 0;
}

static int numbered_writes(unsigned long count)
{
    for (unsigned long i = 0; i < count; ++i) {
        uint8_t frame[9] = {'W'};
        for (unsigned byte = 0; byte < 8; ++byte)
            frame[byte + 1] = (uint64_t)i >> (8 * byte);
        if (write_all(frame, sizeof(frame)))
            return 43;
    }
    uint8_t total[9] = {'T'};
    for (unsigned byte = 0; byte < 8; ++byte)
        total[byte + 1] = (uint64_t)count >> (8 * byte);
    return write_all(total, sizeof(total)) ? 43 : 0;
}

static int block_io(unsigned long expected)
{
    unsigned long offset = 0;
    for (;;) {
        const ssize_t count = read(STDIN_FILENO, block, sizeof(block));
        if (count < 0 && errno == EINTR)
            continue;
        if (count < 0)
            return 44;
        if (count == 0)
            return offset == expected ? 0 : 45;
        for (ssize_t i = 0; i < count; ++i)
            block[i] ^= (uint8_t)(7 * (offset + i) + 3);
        if (write_all(block, count))
            return 46;
        offset += count;
    }
}

int main(int argc, char **argv)
{
    if (argc != 3)
        return 42;
    char *end;
    errno = 0;
    const unsigned long count = strtoul(argv[2], &end, 10);
    if (errno || end == argv[2] || *end || count == 0 || argv[2][0] == '-')
        return 42;
    if (strcmp(argv[1], "small") == 0)
        return small_writes(count);
    if (strcmp(argv[1], "numbered") == 0)
        return numbered_writes(count);
    if (strcmp(argv[1], "block") == 0)
        return block_io(count);
    return 42;
}
