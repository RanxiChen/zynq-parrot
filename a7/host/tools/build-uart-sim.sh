#!/usr/bin/env bash
set -euo pipefail
base=$1
out=$2
mkdir -p "$out/obj"
base=$(realpath "$base")
out=$(realpath "$out")
# Rebuild the same exported Verilator sources with host optimization.
for file in "$base"/obj/*.cpp "$base"/obj/*.h "$base"/obj/*.mk; do
    cp "$file" "$out/obj/"
done
cp "$base/main.cpp" "$base/top_inputs.h" "$out/"
(
    cd "$out"
    sha256sum main.cpp top_inputs.h obj/*.cpp obj/*.h > source.sha256
)
clang++ --version > "$out/clang.version"
verilator --version > "$out/verilator.version"
make -C "$out/obj" -f VRocketSystem.mk -j 4 VM_USER_DIR="$out" \
    VM_USER_CFLAGS="-I$out -O3 -march=native" \
    OPT_FAST="-O3 -march=native" OPT_SLOW="-O2 -march=native" \
    OPT_GLOBAL="-O3 -march=native" > "$out/build.log" 2>&1
sha256sum "$out/obj/VRocketSystem" > "$out/simulator.sha256"
