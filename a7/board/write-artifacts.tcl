report_route_status -file $out/reports/route-status.rpt
report_timing_summary -delay_type min_max -report_unconstrained -check_timing_verbose \
    -file $out/reports/timing-summary.rpt
report_bus_skew -file $out/reports/bus-skew.rpt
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
set bus [report_bus_skew -return_string]
if {[string first {Slack (VIOLATED)} $bus] >= 0} {error "Bus skew audit failed."}
set route [report_route_status -return_string]
if {![regexp {nets with routing errors[^:]*:\s*0} $route]} {error "Routing audit failed."}
write_checkpoint -force $out/a7-$profile-routed.dcp
write_debug_probes -force $out/a7-$profile.ltx
write_bitstream -force $out/a7-$profile.bit
puts "A7_BITSTREAM_PASS $profile"
