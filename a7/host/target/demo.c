#include <stdio.h>
#include <string.h>
#include <sys/stat.h>
#include <unistd.h>

static unsigned char buffer[8192] __attribute__((aligned(4096)));
static char stdio_buffer[256];

static int buffering_probe(const char *mode)
{
    if (strcmp(mode, "default") != 0) {
        int policy;
        if (strcmp(mode, "line") == 0)
            policy = _IOLBF;
        else if (strcmp(mode, "full") == 0)
            policy = _IOFBF;
        else if (strcmp(mode, "none") == 0)
            policy = _IONBF;
        else
            return 8;
        if (setvbuf(stdout, stdio_buffer, policy, sizeof(stdio_buffer)) != 0)
            return 9;
    }

    struct stat st;
    if (fstat(STDOUT_FILENO, &st) != 0)
        return 10;
    if (fputs(S_ISCHR(st.st_mode) ? "S_IFCHR\n" : "not S_IFCHR\n", stdout) < 0 ||
        fputs("alpha", stdout) < 0 ||
        fputs(" beta\n", stdout) < 0 ||
        fputs("gamma", stdout) < 0 ||
        fputs(" delta\n", stdout) < 0 ||
        fflush(stdout) != 0)
        return 11;
    return 0;
}

int main(int argc, char **argv)
{
    if (argc == 3 && strcmp(argv[1], "buffer") == 0)
        return buffering_probe(argv[2]);
    if (argc != 3 || argv[0][0] == '\0' ||
        strcmp(argv[1], "run") != 0 || strcmp(argv[2], "zfase") != 0 ||
        argv[argc] != NULL)
        return 12;

    static const char prefix[] = "ZFASE_BEGIN\n";
    static const char suffix[] = "\nZFASE_RESUMED\n";
    unsigned char *payload = buffer + 4096 - 64;
    for (size_t i = 0; i < 640; ++i) {
        if (payload[i] != 0)
            return 13;
        payload[i] = 'A' + i % 26;
    }

    if (write(STDOUT_FILENO, prefix, sizeof(prefix) - 1) != sizeof(prefix) - 1 ||
        write(STDOUT_FILENO, payload, 640) != 640 ||
        write(STDOUT_FILENO, suffix, sizeof(suffix) - 1) != sizeof(suffix) - 1)
        return 14;
    return 37;
}
