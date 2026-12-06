#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
out=${1:-build/vm}
mkdir -p "$out"
cc=${RISCV_CC:-riscv64-unknown-elf-gcc}
build() {
    local name=$1 source=$2
    shift 2
    "$cc" -nostdlib -static -march=rv64gc -mabi=lp64d -Wl,--no-relax \
        "$@" -o "$out/$name.elf" "target/vm/$source.S"
}
build unmapped unmapped
build ro-write cases -DRO_WRITE
build nx-fetch cases -DNX_FETCH
build supervisor-read cases -DSUPERVISOR_READ
build remap cases -DREMAP
build cross-4k cases -DCROSS -DSPAN=16384
build heap-4k cases -DHEAP -DSPAN=16384
build cross-2m cases -DCROSS -DSPAN=4194304 -T target/vm/layout.ld
build heap-2m cases -DHEAP -DSPAN=4194304
build cross-sparse cases -DCROSS -DSPAN=16384 -T target/vm/layout.ld -Wl,--defsym=sparse=1
