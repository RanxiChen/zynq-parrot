#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/../.." && pwd)
cd "$root"
profile=$1
out=$(realpath -m "$2")
mkdir -p "$out"
git rev-parse HEAD > "$out/source-revision"
vivado=/home/chen/Tool/FPGA/Vivado/2022.2/bin/vivado
run() {
    "$vivado" -mode batch -source "$root/a7/board/build.tcl" \
        -log "$out/vivado.log" -journal "$out/vivado.jou" -tclargs "$root" "$out" "$profile"
}
while true; do
    for slot in 0 1; do
        exec 9>"/home/chen/.locks/vivado-slot-$slot"
        if flock -n 9; then
            printf 'Reserved Vivado slot %s\n' "$slot"
            run
            exit
        fi
        exec 9>&-
    done
    sleep 10
done
