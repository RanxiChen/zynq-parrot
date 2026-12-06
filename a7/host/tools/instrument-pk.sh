#!/usr/bin/env bash
set -euo pipefail
source_repo=$1
destination=$2
revision=$3

git clone --quiet --no-local "$source_repo" "$destination"
git -C "$destination" checkout --quiet --detach "$revision"
python3 - "$destination/pk/handlers.c" <<'PY'
import pathlib
import sys

path = pathlib.Path(sys.argv[1])
original = path.read_text()
anchor = "  tf->gpr[10] = do_syscall"
logging = """#include "frontend.h"
#include <fcntl.h>

static void zfase_trace(const char *format, ...)
{
  static long output = -1;
  if (output < 0) {
    char path[] = "/proc/self/fd/2";
    output = frontend_syscall(SYS_openat, AT_FDCWD, kva2pa(path),
                              sizeof(path), O_WRONLY, 0, 0, 0);
    kassert(output >= 0);
  }
  char line[256];
  va_list args;
  va_start(args, format);
  int size = vsnprintf(line, sizeof(line), format, args);
  va_end(args);
  kassert(size > 0 && size < sizeof(line));
  long written = frontend_syscall(SYS_write, output, kva2pa(line),
                                 size, 0, 0, 0, 0);
  kassert(written == size);
}
"""
entry = '''  zfase_trace("ZFASE_ENTER,%lx,%lx,%lx,%lx,%lx,%lx,%lx,%lx\\n",
              (unsigned long)tf->epc, (unsigned long)tf->gpr[17],
              (unsigned long)tf->gpr[10], (unsigned long)tf->gpr[11],
              (unsigned long)tf->gpr[12], (unsigned long)tf->gpr[13],
              (unsigned long)tf->gpr[14], (unsigned long)tf->gpr[15]);
'''
after = "  tf->epc += 4;"
if original.count(anchor) != 1 or original.count(after) != 1:
    raise SystemExit("pk syscall handler differs from the reference")
out = original.replace(anchor, entry + anchor)
out = out.replace(after, '''  zfase_trace("ZFASE_RETURN,%lx\\n", (unsigned long)tf->gpr[10]);
''' + after)
out = out.replace('#include "mmap.h"\n', '#include "mmap.h"\n' + logging)
path.write_text(out)
PY
mkdir "$destination/build"
cd "$destination/build"
../configure --host=riscv64-linux-gnu
make -j4 pk
