#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/../.." && pwd)
cd "$root"
profile=$1
mode=${3:-fresh}
out=$(realpath -m "$2")
mkdir -p "$out"
git rev-parse HEAD > "$out/source-revision"
vivado=/home/chen/Tool/FPGA/Vivado/2022.2/bin/vivado
source_script=$root/a7/board/build.tcl
arguments=("$root" "$out" "$profile" "$mode")
if [[ "$mode" == reroute || "$mode" == hold-fix || "$mode" == reset-fabric ]]; then
    source_script=$root/a7/board/close-timing.tcl
    arguments+=("$(realpath "$4")")
fi
run() {
    cores=$(python3 -c 'import os, sys; cpus=sorted(os.sched_getaffinity(0)); first=int(sys.argv[1])*4; print(",".join(map(str, cpus[first:first+4] or cpus[:4])))' "$1")
    taskset --cpu-list "$cores" "$vivado" -mode batch -source "$source_script" \
        -log "$out/vivado.log" -journal "$out/vivado.jou" -tclargs "${arguments[@]}"
}
while true; do
    for slot in 0 1; do
        exec 9>"/home/chen/.locks/vivado-slot-$slot"
        if flock -n 9; then
            printf 'Reserved Vivado slot %s\n' "$slot"
            run "$slot"
            exit
        fi
        exec 9>&-
    done
    sleep 10
done
