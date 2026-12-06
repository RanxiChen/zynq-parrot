#!/usr/bin/env bash
set -euo pipefail
runtime=$1
fsm=$2
microcode=$3
reference=$4
out=$5
mkdir -p "$out"
sha256sum "$runtime" "$fsm" "$microcode" build/target/*.elf > "$out/inputs.sha256"
pids=()
for controller in fsm microcode; do
    if [[ $controller == fsm ]]; then
        sim=$fsm
    else
        sim=$microcode
    fi
    for workload in demo read_input coremark; do
        label=$controller-$workload
        tools/validate.py --runtime "$runtime" --sim "$sim" --reference "$reference" \
            --case "$workload" --evidence "$out/$label" > "$out/$label.console.log" 2>&1 &
        pids+=("$!")
    done
done
status=0
for job in "${pids[@]}"; do
    if ! wait "$job"; then
        status=1
    fi
done
cat "$out/"*.console.log
exit "$status"
