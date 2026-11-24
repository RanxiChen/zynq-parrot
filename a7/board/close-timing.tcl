if {[llength $argv] != 5} {error "Usage: close-timing.tcl SOURCE OUTPUT LINK MODE CHECKPOINT"}
lassign $argv root out profile mode seed
set_param general.maxThreads 4
open_checkpoint $seed
file mkdir $out/reports
puts "A7_TIMING_INITIAL $profile mode=$mode from=$seed"
report_timing_summary -delay_type min_max -max_paths 5 -file $out/reports/initial-timing.rpt
if {$mode eq "reroute"} {
    route_design -directive Explore
} elseif {$mode eq "hold-fix"} {
    phys_opt_design -directive ExploreWithAggressiveHoldFix
    route_design -directive Explore
} else {
    error "Unknown timing repair mode $mode"
}
write_checkpoint -force $out/attempt-routed.dcp
source $root/a7/board/write-artifacts.tcl
