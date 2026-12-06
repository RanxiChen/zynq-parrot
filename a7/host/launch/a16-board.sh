#!/usr/bin/env bash
set -euo pipefail
if (( $# != 2 )); then
    echo "Usage: sudo a16-board.sh boom|cva6|blackparrot OUT" >&2
    exit 2
fi
platform=$1
case "$platform" in boom|cva6|blackparrot) ;; *) exit 2;; esac
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
out=$(realpath -m "$2")
mkdir "$out"
cd "$out"
date --iso-8601=seconds > started.txt
uname -a > uname.txt
lspci -Dnnk > lspci.txt
mapfile -t bdfs < <(lspci -Dn -d 10ee:9038 | awk '{print $1}')
[[ ${#bdfs[@]} == 1 ]]
bdf=${bdfs[0]}
device=/sys/bus/pci/devices/$bdf
export ZFASE="$root/bin/zfase"
export ZFASE_BAR="$device/resource0"
export ZFASE_H2C=/dev/xdma0_h2c_0
export ZFASE_C2H=/dev/xdma0_c2h_0
probe=("$ZFASE_BAR" "$ZFASE_H2C" "$ZFASE_C2H")
launcher="$root/launch/$platform-pcie.sh"
reset="$root/bin/pcie-reset"
module=${ZFASE_XDMA_MODULE:-"/lib/modules/$(uname -r)/xdma/xdma.ko"}
cpu=${ZFASE_CPU:-$(awk '/Cpus_allowed_list/{split($2,a,/[-,]/); print a[1]}' /proc/self/status)}
lspci -D -s "$bdf" -vv > endpoint.txt
[[ -r $ZFASE_BAR && -w $ZFASE_BAR ]]

load_xdma() {
    local mode=$1
    local bindings=(/sys/bus/pci/drivers/xdma/????:??:??.?)
    for binding in "${bindings[@]}"; do
        [[ ! -L $binding || ${binding##*/} == "$bdf" ]] || return 1
    done
    [[ $(modinfo -F name "$module") == xdma ]]
    [[ $(modinfo -F vermagic "$module" | cut -d' ' -f1) == "$(uname -r)" ]]
    sha256sum "$module" >> xdma-module.sha256
    if [[ -d /sys/module/xdma ]]; then
        rmmod xdma
    fi
    insmod "$module" "poll_mode=$mode"
    udevadm settle --timeout=15
    local current
    current=$(cat /sys/module/xdma/parameters/poll_mode)
    printf 'requested=%s observed=%s\n' "$mode" "$current" >> xdma-modes.txt
    case "$mode:$current" in 0:0|0:N|1:1|1:Y) ;; *) return 1;; esac
}

check_xdma() {
    [[ $(basename "$(readlink "$device/driver")") == xdma ]]
    for node in "$ZFASE_H2C" "$ZFASE_C2H"; do
        [[ -c $node && -r $node && -w $node ]]
        [[ $(udevadm info -q path -n "$node") == *"/$bdf/"* ]]
    done
}

if [[ $platform != blackparrot ]]; then
    if [[ ! -L $device/driver ]]; then load_xdma 0; fi
    check_xdma
    cat /sys/module/xdma/parameters/poll_mode > xdma-initial-mode.txt
fi

run_app() {
    local label=$1 mode=$2 trace=$3 input=$4 expected=$5
    shift 5
    local dest="$out/$label"
    mkdir -p "$dest"
    printf '%s %s\n' "$(date --iso-8601=seconds)" "$label" | tee -a progress.log
    "$reset" "$ZFASE_BAR" > "$dest/reset.log" 2>&1
    local args=(--poll "$mode" --csv "$dest/events.csv" --next-timeout-ms 28800000)
    if [[ $trace == yes ]]; then args+=(--trace-commands "$dest/commands.csv"); fi
    printf '%q ' taskset -c "$cpu" "$launcher" "${args[@]}" "$@" > "$dest/command.sh"
    printf '\n' >> "$dest/command.sh"
    local rc=0
    /usr/bin/time -f '%e' -o "$dest/wall-seconds" taskset -c "$cpu" "$launcher" "${args[@]}" "$@" \
        < "$input" > "$dest/stdout.bin" 2> "$dest/stderr.log" || rc=$?
    printf '%s\n' "$rc" > "$dest/exit-status"
    [[ $rc == "$expected" ]]
    if [[ $trace == yes ]]; then
        python3 "$root/tools/analyze-command-trace.py" "$dest/commands.csv" > "$dest/timing.json"
    fi
}

bench() {
    local label=$1
    shift
    "$reset" "$ZFASE_BAR" > "$label-reset.log" 2>&1
    taskset -c "$cpu" "$root/bin/a15-curve" "$@" --pcie "${probe[@]}" \
        > "$label.csv" 2> "$label.log"
}

ref="$root/reference"
target="$root/target"
workload() {
    local label=$1 mode=$2 trace=$3 case_name=$4 elf=$5
    shift 5
    run_app "$label" "$mode" "$trace" "$ref/$case_name/input.bin" \
        "$(cat "$ref/$case_name/plain/exit-status")" "$target/$elf.elf" "$@"
    python3 "$root/tools/check-board-workload.py" "$case_name" "$ref/$case_name" "$out/$label"
}

e53() {
    local mode=$1 trace=$2 name="e53-$1-$2"
    workload "$name/demo" "$mode" "$trace" demo demo run zfase
    workload "$name/read_input" "$mode" "$trace" read_input read_input
    workload "$name/coremark" "$mode" "$trace" coremark coremark 0 0 0x66 10
    awk -F, '$1 == "syscall" {n++} END {print n; exit n != 44}' "$name"/*/events.csv > "$name/event-count.txt"
}

extra=()
if [[ $platform == blackparrot ]]; then extra+=(--bar-only); fi
bench e52 --e52 "${extra[@]}"
e53 spin yes
e53 spin no
workload e54-demo spin no demo demo run zfase
workload e54-read_input spin no read_input read_input
workload e54-coremark spin no coremark-2000 coremark-2000 0 0 0x66 2000
workload e54-coremark-trace spin yes coremark-2000 coremark-2000 0 0 0x66 2000

if [[ $platform == cva6 ]]; then
    e53 sleep yes
    workload e54-coremark-sleep sleep no coremark-2000 coremark-2000 0 0 0x66 2000
    for seed in 161 162 163; do bench "a15-interleaved-$seed" --shuffle "$seed"; done
    initial=$(cat xdma-initial-mode.txt)
    restore_xdma() {
        case "$initial" in 0|N) load_xdma 0;; 1|Y) load_xdma 1;; *) return 1;; esac
    }
    trap restore_xdma EXIT
    load_xdma 0
    check_xdma
    bench a15-xdma-interrupt --shuffle 164
    load_xdma 1
    check_xdma
    bench a15-xdma-poll --shuffle 164
    restore_xdma
    trap - EXIT
fi

run_app e56-small spin no /dev/null 0 "$target/pressure.elf" small 100000
cmp e56-small/stdout.bin "$ref/small-long/plain/stdout.bin"
run_app e56-numbered spin no /dev/null 0 "$target/pressure.elf" numbered 100000
python3 "$root/tools/check-numbered-pressure.py" e56-numbered/stdout.bin 100000 > numbered-check.txt
run_app e56-block spin no "$ref/block-long/input.bin" 0 "$target/pressure.elf" block 1048576
cmp e56-block/stdout.bin "$ref/block-long/plain/stdout.bin"
printf Z > target-cycle.input
run_app e53-target-cycle spin yes target-cycle.input 0 --enable-user-cycle "$target/syscall_cycles.elf"
if [[ ${A16_SKIP_LONG:-0} != 1 ]]; then
    workload e56-coremark spin no coremark-long coremark 0 0 0x66 600000
fi
date --iso-8601=seconds > finished.txt
