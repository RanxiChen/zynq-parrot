if {[llength $argv] != 4} {error "Usage: build.tcl SOURCE OUTPUT uart|pcie fresh|resume"}
lassign $argv root out profile mode
if {$mode ni {fresh resume}} {error "Unknown build mode $mode"}
set root [file normalize $root]
set out [file normalize $out]
if {$profile ni {uart pcie}} {error "Unknown build profile $profile"}
set_param general.maxThreads 4
if {$mode eq "fresh"} {
    create_project a7-$profile $out/project -part xcku040-ffva1156-2-e
    config_ip_cache -disable_cache
    set_property target_language Verilog [current_project]
    set_property XPM_LIBRARIES {XPM_CDC XPM_MEMORY} [current_project]
} else {
    open_project $out/project/a7-$profile.xpr
    reset_run synth_1
}
set includes {}
set rtl {}
foreach entry [split [string trim [exec python3 $root/a7/sources.py --fpga]] "\n"] {
    if {[string first "+incdir+" $entry] == 0} {
        lappend includes $root/[string range $entry 8 end]
    } else {
        lappend rtl $root/$entry
    }
}
lappend rtl $root/a7/rtl/a7_fase_system.sv $root/../ctrl-v1/rtl/NulCPUCtrlMPMicrocode.v $root/../ctrl-v1/rtl/NulCPUCtrlMP.v
lappend rtl $root/a7/board/a7_ddr_gate.sv $root/a7/board/a7_io_error.sv $root/a7/board/a7_kcu105.sv
set defines {BP_FASE}
if {$profile eq "uart"} {
    lappend rtl $root/a7/reuse/cheshire_fase_uart.sv $root/a7/reuse/uart_primitives.v
} else {
    lappend defines A7_PCIE
    foreach file {fase_byte_fifo.v fase_stage1_bar.v fase_stage1_reset.v fase_pcie_clocks.v} {
        lappend rtl $root/a7/reuse/$file
    }
    lappend rtl $root/a7/board/a7_pcie_mailbox.sv $root/a7/board/a7_pcie_link.sv
}
if {$mode eq "fresh"} {
    add_files -norecurse $rtl
} else {
    foreach existing [get_files -of_objects [get_filesets sources_1]] {
        if {[string match "$root/import/*" $existing] && $existing ni $rtl} {
            remove_files $existing
        }
    }
    foreach path $rtl {
        if {![llength [get_files -quiet $path]]} {add_files -norecurse $path}
    }
}
# This pinned HardFloat fork uses SystemVerilog casts in .v sources.
set hardfloat [get_files -regexp {^.*/external/HardFloat/source/.*\.v$}]
if {![llength $hardfloat]} {error "HardFloat sources are missing"}
set_property file_type SystemVerilog $hardfloat
set_property include_dirs $includes [current_fileset]
set_property verilog_define $defines [current_fileset]

if {$mode eq "fresh"} {
    set rom [file normalize $root/../ctrl-v1/src/main/resources/fase_ctrl_microcode.hex]
    add_files -norecurse $rom
    set_property file_type {Memory Initialization Files} [get_files $rom]
    set setup [open $out/pre-synth.tcl w]
    puts $setup {set_param general.maxThreads 4}
    puts $setup {file mkdir src/main/resources}
    puts $setup [list file copy -force $rom src/main/resources/fase_ctrl_microcode.hex]
    puts $setup {puts "A7_CTRL_ROM_STAGED [file normalize src/main/resources/fase_ctrl_microcode.hex]" }
    close $setup
    set setup [open $out/cap-threads.tcl w]
    puts $setup {set_param general.maxThreads 4}
    close $setup
    add_files -fileset utils_1 -norecurse [list $out/pre-synth.tcl $out/cap-threads.tcl]

    create_ip -name clk_wiz -vendor xilinx.com -library ip -version 6.0 -module_name a7_clock
    set_property -dict [list CONFIG.PRIM_SOURCE No_buffer CONFIG.PRIM_IN_FREQ 125.000 \
        CONFIG.CLK_OUT1_PORT clk_50 CONFIG.CLKOUT1_REQUESTED_OUT_FREQ 50.000 \
        CONFIG.USE_LOCKED true CONFIG.USE_RESET true] [get_ips a7_clock]
    create_ip -name vio -vendor xilinx.com -library ip -version 3.0 -module_name a7_status
    set_property -dict [list CONFIG.C_NUM_PROBE_IN 1 CONFIG.C_PROBE_IN0_WIDTH 16 \
        CONFIG.C_NUM_PROBE_OUT 0] [get_ips a7_status]
    generate_target all [get_ips {a7_clock a7_status}]
    foreach ip [get_ips {a7_clock a7_status}] {create_ip_run $ip}
    foreach block [expr {$profile eq "uart" ? {ddr} : {ddr pcie}}] {
        source $root/a7/reuse/create_kcu105_$block.tcl
        set bd [get_files -quiet */kcu105_$block.bd]
        if {[llength $bd] != 1} {error "Missing block design $block"}
        generate_target all $bd
        add_files -norecurse [make_wrapper -files $bd -top]
        create_ip_run $bd
    }

    read_xdc $root/a7/board/kcu105.xdc
    if {$profile eq "uart"} {read_xdc $root/a7/reuse/fase_uart.xdc}
    if {$profile eq "pcie"} {read_xdc $root/a7/reuse/fase_pcie.xdc}
}
set_property top a7_kcu105 [current_fileset]
update_compile_order -fileset sources_1
set_property strategy Flow_PerfOptimized_high [get_runs synth_1]
set_property strategy Performance_ExtraTimingOpt [get_runs impl_1]
foreach synth [get_runs -filter {IS_SYNTHESIS == 1}] {
    set_property STEPS.SYNTH_DESIGN.TCL.PRE $out/cap-threads.tcl $synth
}
set_property STEPS.SYNTH_DESIGN.TCL.PRE $out/pre-synth.tcl [get_runs synth_1]
set_property STEPS.INIT_DESIGN.TCL.PRE $out/cap-threads.tcl [get_runs impl_1]
launch_runs synth_1 -jobs 1
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] ne "100%"} {error "A7_SYNTHESIS_FAILED"}
set synth_log [file join [get_property DIRECTORY [get_runs synth_1]] runme.log]
set fd [open $synth_log]
set synth_diagnostic [read $fd]
close $fd
if {[string first A7_CTRL_ROM_STAGED $synth_diagnostic] < 0 ||
    [regexp -line {.*8-4445.*fase_ctrl_microcode} $synth_diagnostic]} {
    error "ctrl-v1 ROM import failed; see $synth_log"
}
puts "A7_CTRL_ROM_LOAD_CHECK_PASS"
open_run synth_1
file mkdir $out/reports
report_utilization -file $out/reports/synth-utilization.rpt
report_clocks -file $out/reports/synth-clocks.rpt
close_design
puts "A7_SYNTHESIS_PASS $profile"
launch_runs impl_1 -to_step route_design -jobs 1
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] ne "100%"} {error "A7_IMPLEMENTATION_FAILED"}
open_run impl_1
report_route_status -file $out/reports/route-status.rpt
report_timing_summary -delay_type min_max -report_unconstrained -check_timing_verbose \
    -file $out/reports/timing-summary.rpt
report_clock_interaction -file $out/reports/clock-interaction.rpt
report_cdc -file $out/reports/cdc.rpt
report_utilization -file $out/reports/route-utilization.rpt
report_utilization -hierarchical -file $out/reports/route-hierarchy.rpt
report_drc -file $out/reports/drc.rpt
set setup_path [get_timing_paths -delay_type max -max_paths 1]
set hold_path [get_timing_paths -delay_type min -max_paths 1]
if {[llength $setup_path] != 1 || [llength $hold_path] != 1} {error "No timed clock paths"}
set wns [get_property SLACK $setup_path]
set whs [get_property SLACK $hold_path]
puts "A7_ROUTED $profile WNS=$wns WHS=$whs"
if {$wns < 0 || $whs < 0} {error "Timing failed."}
set route [report_route_status -return_string]
if {![regexp {nets with routing errors[^:]*:\s*0} $route]} {error "Routing audit failed."}
write_checkpoint -force $out/a7-$profile-routed.dcp
write_debug_probes -force $out/a7-$profile.ltx
write_bitstream -force $out/a7-$profile.bit
puts "A7_BITSTREAM_PASS $profile"
