#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
case "$1" in uart|pcie) link=$1 ;; *) exit 2 ;; esac
run=$(realpath "$2")
workspace=$(realpath ..)
queue=/home/chen/board-queue
out=$queue/20261124-A7-blackparrot-$link
[[ ! -e "$out" ]]
rg -qx "A7_BITSTREAM_PASS $link" "$run/vivado.log"
[[ -s "$run/a7-$link.bit" && -s "$run/a7-$link.ltx" ]]
stage=$(mktemp -d "$queue/.a7-$link.XXXXXX")
trap 'test ! -d "$stage" || rm -rf -- "$stage"' EXIT
install -d "$stage"/{images,reports,elf,reference}
install -m 0644 "$run/a7-$link.bit" "$run/a7-$link.ltx" "$stage/images/"
install -m 0644 "$run"/reports/*.rpt "$stage/reports/"
install -m 0644 LICENSE "$stage/LICENSE-ZynqParrot"
install -m 0644 import/black-parrot/LICENSE "$stage/LICENSE-BlackParrot"
install -m 0644 import/black-parrot/external/basejump_stl/LICENSE "$stage/LICENSE-BaseJump-STL"
install -m 0644 /home/chen/zfase-sw/build/target/{demo,read_input,coremark}.elf "$stage/elf/"
(
    cd "$stage/elf"
    sha256sum --check <<'ELF'
9949ece2dd49c8703c3d81572236a51869b52fccec12778ae151b4051332709f  demo.elf
4d0933babfb861eeabd71244de3888e5c05286d245f45e46a2e2482f04fbb0ee  read_input.elf
30665c1d68703f7d8b0ba0ce432465ca359b7de15c3d527daff36ed14535b99e  coremark.elf
ELF
)
reference=$workspace/evidence/p0-elf/spike-pk
install -m 0644 "$reference"/{empty,input}.bin "$stage/reference/"
for case in demo read_input coremark; do
    install -d "$stage/reference/$case"/{plain,trace}
    install -m 0644 "$reference/$case"/plain/{command.json,exit-status,stdout.bin} \
        "$stage/reference/$case/plain/"
    install -m 0644 "$reference/$case/trace/syscalls.csv" "$stage/reference/$case/trace/"
done
install -m 0755 "$workspace/build/host-portable/zfase" a7/handoff/validate-board.py "$stage/"
install -m 0644 /home/chen/zfase-sw/tools/{validate,m1}.py "$stage/"
if [[ "$link" == pcie ]]; then
    install -m 0755 "$workspace/build/pcie-reset" "$stage/"
fi
{
    git branch --show-current
    git show -s --format='zparrot %D %H' "$(<"$run/source-revision")"
    git -C import/black-parrot show -s --format='black-parrot %D %H'
    git -C import/black-parrot-subsystems show -s --format='subsystems %D %H'
    git -C "$workspace/ctrl-v1" show -s --format='ctrl-v1 %D %H'
    git -C "$workspace/host" show -s --format='host %D %H'
    sha256sum "$workspace/ctrl-v1"/src/main/resources/fase_ctrl_microcode.hex
    printf 'Vivado build directory %s\n' "$run"
    rg '^A7_(SYNTHESIS_PASS|ROUTED|BITSTREAM_PASS)' "$run/vivado.log"
} > "$stage/SOURCES.txt"
cat > "$stage/README.md" <<EOF
# A7 BlackParrot KCU105 · $link

KCU105 xcku040，单核 BlackParrot，50 MHz，DDR4，ctrl-v1 微码版。镜像和探针位于 images/。
此包供 A6 上板验证。开始前向用户确认 PCIe Host 已关机，先完成 FPGA 独立上电和烧录，再开 Host。换镜像前先关 Host。
保留 DDR 校准与控制器就绪截图、Host 原始日志和逐个用例的结果文件。

## 验收目标

- E3-1 与 E4-7 的 BlackParrot 功能证据。上板检查停驻、页装载、Sv39 U 态 ELF 执行和 ECALL 恢复。上板镜像为微码版，FSM 对照来自 P2。
- E3-3 与第五章的运行链路证据。保留 events.csv 的 syscall PC、序号、返回值、接口命令序列与目标周期。
- E3-6 的两栏源码变更统计见 A7 验收记录。时序和资源见 reports/。本包不改变控制器和微码。

先运行 \`sha256sum --check READY && python3 -B validate-board.py --verify-package\`。
VIO 探针 transport_status[4] 为 DDR 就绪，bit 3 为链接就绪，bit 2 为故障。三颗 LED 的 bit 0、1、2 对应 DDR、控制器和故障。三项测试结果分别需要显示 PASS。
EOF
if [[ "$link" == uart ]]; then
    cat >> "$stage/README.md" <<'UART'

## UART

等待 DDR 和 controller 就绪。UART 使用 CP2105 对应的数据口，460800 baud。
每个 workload 前从 FPGA 板级重新复位系统，等两项就绪指示回到 1。用各自的证据路径运行三次。
已开 Host 时由 A6 依规则处理复位。此脚本只运行软件，不烧录也不触发硬件复位。

    python3 -B validate-board.py --uart /dev/serial/by-id/<A6确认的数据口> --case demo --evidence /tmp/a7-uart-run
    python3 -B validate-board.py --uart /dev/serial/by-id/<A6确认的数据口> --case read_input --evidence /tmp/a7-uart-run
    python3 -B validate-board.py --uart /dev/serial/by-id/<A6确认的数据口> --case coremark --evidence /tmp/a7-uart-run

预计 5–8 分钟，含装载、每项前的板级复位与日志保存。VIO 的预期状态为 0x001a。
UART
else
    cat >> "$stage/README.md" <<'PCIE'

## PCIe

Host 冷开后记录 lspci -vv 的 Xilinx 10ee:9038 和 LnkSta，预期 8 GT/s ×8。使用对应 XDMA 用户 BAR 节点。
确认 DDR 和 controller 就绪后启动一键脚本。脚本每项前通过 BAR 软复位，并保留复位 epoch。
预期复位后低状态位为 0x18，req、resp FIFO 均为空。H2C/C2H 页访问关闭，页数据经同一 BAR 走 PGWT/PGRD/PGZERO。

    python3 -B validate-board.py --pcie /dev/xdma0_user --evidence /tmp/a7-pcie-run

也可用 --case 选择单个。预计 5–8 分钟，含 Host 冷启动、枚举和日志保存。
PCIE
fi
cat >> "$stage/README.md" <<'CHECK'

## 预期负载结果

| 用例 | 退出值 | Syscall | 预期内容 |
| --- | ---: | ---: | --- |
| demo | 37 | 4 | stdout 667 B，与封存的 Spike+pk 参照逐字节一致 |
| read_input | 0 | 13 | 5000 B，FNV-1a b7b3b57d，short=1、eof=1 |
| CoreMark | 0 | 27 | 10 次迭代，CRC e714/1fd7/8e3a/fcaf。时间字段随运行变化，少于 10 秒的提示是已知结果 |

输入、ELF、参照 stdout 和 syscalls.csv 都随包存放。脚本会检查退出值、stdout、syscall PC、序号与返回值。
若运行失败，保留原目录，带新证据目录复测。
CHECK
(
    cd "$stage"
    find . -type f -print0 | sort -z | xargs -0 sha256sum
) > "$workspace/build/a7-$link-READY"
# Preflight while the directory is still outside the A6-visible naming convention.
(
    cd "$stage"
    sha256sum --check "$workspace/build/a7-$link-READY"
    ./zfase --help | rg -- '--no-dma-pages'
)
install -m 0444 "$workspace/build/a7-$link-READY" "$stage/READY"
python3 -B "$stage/validate-board.py" --verify-package
mv -T -n "$stage" "$out"
[[ -f "$out/READY" && ! -d "$stage" ]]
printf '%s\n' "$out"
