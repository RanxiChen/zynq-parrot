#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
sw=/home/chen/zfase-sw
workspace=$(realpath ..)
reference=$workspace/evidence/p0-elf/spike-pk
build=$workspace/build
evidence=$workspace/evidence
profile=$1
shift
label=$profile
if [[ "${A7_FPGA_MODELS:-0}" == 1 ]]; then
    label=fpga-$profile
fi
a7/sim/build.sh "$profile" "$build/$label" > "$evidence/p2-$label-build.log" 2>&1
out=$(mktemp -d "$evidence/p2-$label.XXXXXX")
bit_cycles=108
[[ "$profile" == *-fast ]] && bit_cycles=12
cat > "$out/launch" <<LAUNCH
#!/usr/bin/env bash
set -e
mkdir -p src/main/resources
cp "$workspace/ctrl-v1/src/main/resources/fase_ctrl_microcode.hex" src/main/resources/
export A7_UART_BIT_CYCLES=$bit_cycles
exec "$build/$label/Va7_run" "\$@"
LAUNCH
chmod +x "$out/launch"
pids=()
for case in "$@"; do
    (python3 -B "$sw/tools/validate.py" --case "$case" --runtime "$sw/build/host/zfase" \
        --sim "$out/launch" --reference "$reference" --evidence "$out/$case" \
        --timeout 3600 2>&1 | tee "$out/$case.result.log") &
    pids+=("$!")
done
failed=0
for pid in "${pids[@]}"; do
    wait "$pid" || failed=1
done
exit "$failed"
