#include <errno.h>
#include <inttypes.h>
#include <stdio.h>
#include <unistd.h>

static unsigned char buffer[8192] __attribute__((aligned(4096)));

int main(void)
{
    unsigned char *payload = buffer + 4096 - 64;
    const size_t capacity = 4096 + 64;
    size_t total = 0;
    int short_read = 0;
    uint32_t hash = UINT32_C(2166136261);

    for (;;) {
        ssize_t received = read(STDIN_FILENO, payload, capacity);
        if (received < 0 && errno == EINTR)
            continue;
        if (received < 0)
            return 20;
        if (received == 0)
            break;

        short_read |= (size_t)received < capacity;
        total += (size_t)received;
        for (ssize_t i = 0; i < received; ++i) {
            hash ^= payload[i];
            hash *= UINT32_C(16777619);
        }
    }

    printf("bytes=%zu fnv1a=%08" PRIx32 " short=%d eof=1\n", total, hash, short_read);
    return 0;
}
