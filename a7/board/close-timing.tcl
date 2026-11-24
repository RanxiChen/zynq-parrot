if {[llength $argv] != 5} {error "Usage: close-timing.tcl SOURCE OUTPUT LINK MODE CHECKPOINT"}
lassign $argv root out profile mode seed
set_param general.maxThreads 4
open_checkpoint $seed
file mkdir $out/reports
puts "A7_TIMING_INITIAL $profile mode=$mode from=$seed"
report_timing_summary -delay_type min_max -max_paths 5 -file $out/reports/initial-timing.rpt
if {$mode eq "reroute"} {
    route_design -directive Explore
} elseif {$mode eq "reset-fabric"} {
    set reset_driver [get_cells -hier -filter {NAME =~ */u.unicore/reset_r_reg}]
    if {[llength $reset_driver] != 1} {error "Missing unique BlackParrot reset driver"}
    set reset_out [get_pins -of_objects $reset_driver -filter {REF_PIN_NAME == Q}]
    set reset_net [get_nets -of_objects $reset_out]
    if {[llength $reset_net] != 1} {error "Missing unique BlackParrot reset net"}
    set_property CLOCK_BUFFER_TYPE NONE $reset_net
    puts "A7_RESET_FABRIC $reset_net CLOCK_BUFFER_TYPE=[get_property CLOCK_BUFFER_TYPE $reset_net]"
    place_design -directive ExtraTimingOpt
    set inserted_reset_buffers [get_cells -quiet -hier -filter {REF_NAME == BUFGCE && NAME =~ */u.unicore/reset_r*_bufg*}]
    if {[llength $inserted_reset_buffers]} {error "Reset net still uses a global buffer"}
    write_checkpoint -force $out/placed-fabric-reset.dcp
    phys_opt_design -directive Explore
    route_design -directive Explore
} elseif {$mode eq "hold-fix"} {
    phys_opt_design -directive ExploreWithAggressiveHoldFix
    route_design -directive Explore
} else {
    error "Unknown timing repair mode $mode"
}
write_checkpoint -force $out/attempt-routed.dcp
source $root/a7/board/write-artifacts.tcl
