#define _POSIX_C_SOURCE 200809L
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

enum { bar_bytes = 0x10000, tx_count = 0x04 / 4, rx_count = 0x08 / 4,
       abi = 0x0c / 4, command = 0x30 / 4, status = 0x34 / 4 };

int main(int argc, char **argv)
{
    if (argc != 2) {
        fprintf(stderr, "usage: %s XDMA-user-BAR\n", argv[0]);
        return 2;
    }
    const int fd = open(argv[1], O_RDWR | O_SYNC);
    if (fd < 0) {
        perror("open BAR");
        return 1;
    }
    void *mapped = mmap(NULL, bar_bytes, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    close(fd);
    if (mapped == MAP_FAILED) {
        perror("mmap BAR");
        return 1;
    }
    volatile uint32_t *const regs = mapped;
    if (regs[abi] != 0x46533333) {
        fputs("unexpected BAR ABI\n", stderr);
        munmap(mapped, bar_bytes);
        return 1;
    }

    const uint32_t old_epoch = regs[status] & 0xff00;
    regs[command] = 1;
    const struct timespec interval = {.tv_sec = 0, .tv_nsec = 10000000};
    int result = 1;
    for (int i = 0; i < 1500; ++i) {
        const uint32_t state = regs[status];
        if ((state & 0xff00) != old_epoch) {
            if (state & 4) {
                fprintf(stderr, "controller reset fault 0x%04x\n", state);
                break;
            }
            if ((state & 0x1f) == 0x18) {
                if (regs[tx_count] == 0 && regs[rx_count] == 0) {
                    printf("0x%04x\n", state);
                    result = 0;
                } else {
                    fputs("BAR reset left FIFO data\n", stderr);
                }
                break;
            }
        }
        nanosleep(&interval, NULL);
        if (i == 1499) fputs("BAR reset timed out\n", stderr);
    }
    munmap(mapped, bar_bytes);
    return result;
}
