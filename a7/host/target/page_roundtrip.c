#include <stdint.h>
#include <unistd.h>

/* A full-page syscall buffer forces the PCIe path in both DMA directions. */
_Alignas(4096) static uint8_t page[4096];

int main(void)
{
    if (read(STDIN_FILENO, page, sizeof(page)) != (ssize_t)sizeof(page))
        return 31;
    for (size_t i = 0; i < sizeof(page); ++i)
        page[i] ^= (uint8_t)(7 * i + 3);
    if (write(STDOUT_FILENO, page, sizeof(page)) != (ssize_t)sizeof(page))
        return 32;
    return 0;
}
