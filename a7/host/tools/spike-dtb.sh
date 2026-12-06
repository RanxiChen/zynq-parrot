#!/usr/bin/env bash
set -euo pipefail
spike=$1
pk=$2
elf=$3
out=$4
mkdir -p "$out"
"$spike" --isa=rv64gc --dump-dts "$pk" "$elf" > "$out/spike-default.dts"
dtc -q -I dts -O dtb -o "$out/spike-no-uart.dtb" "$out/spike-default.dts"
# The default NS16550 model polls fd 0 independently of pk's HTIF stdin.
fdtput -r "$out/spike-no-uart.dtb" /soc/ns16550@10000000
fdtput -d "$out/spike-no-uart.dtb" /chosen stdout-path
dtc -q -I dtb -O dts "$out/spike-no-uart.dtb" > "$out/spike-no-uart.dts"
