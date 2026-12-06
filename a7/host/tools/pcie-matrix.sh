#!/usr/bin/env bash
set -euo pipefail
runtime=$1
sim=$2
reference=$3
page_reference=$4
out=$5
mkdir -p "$out"
sha256sum "$runtime" "$sim" build/target/*.elf > "$out/inputs.sha256"

run() {
    local case=$1 ref=$2 label=$3
    shift 3
    tools/validate.py --runtime "$runtime" --sim "$sim" --link pcie --reference "$ref" \
        --case "$case" --evidence "$out/$label" "$@" > "$out/$label.console.log" 2>&1
}
run demo "$reference" demo &
demo=$!
run read_input "$reference" read_input &
read_input=$!
run coremark "$reference" coremark &
coremark=$!
run page_roundtrip "$page_reference" page-dma &
page_dma=$!
run page_roundtrip "$page_reference" page-words --page-words &
page_words=$!
status=0
for job in "$demo" "$read_input" "$coremark" "$page_dma" "$page_words"; do
    if ! wait "$job"; then
        status=1
    fi
done
cat "$out/"*.console.log
exit "$status"
