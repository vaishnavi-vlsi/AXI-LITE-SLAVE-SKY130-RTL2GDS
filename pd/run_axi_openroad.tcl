read_lef /usr/local/share/pdk/sky130A/libs.ref/sky130_fd_sc_hd/techlef/sky130_fd_sc_hd__nom.tlef
read_lef /usr/local/share/pdk/sky130A/libs.ref/sky130_fd_sc_hd/lef/sky130_fd_sc_hd.lef
read_liberty /usr/local/share/pdk/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib
read_verilog synth/axi4_lite_sky130_netlist.v
link_design axi4_lite_slave
create_clock -name aclk -period 10.0 [get_ports aclk]
initialize_floorplan -utilization 40 -aspect_ratio 1.0 -core_space 2.0 -site unithd

if { [file exists ""] } {
  make_tracks ""
} else {
  make_tracks
}

# Connect power/ground nets if present in netlist
add_global_connection -net VPWR -pin_pattern {^VPWR$} -power
add_global_connection -net VGND -pin_pattern {^VGND$} -ground
global_connect

set_routing_layers -signal met1-met5 -clock met2-met5
place_pins -hor_layers met3 -ver_layers met2
global_placement
detailed_placement
clock_tree_synthesis -root_buf sky130_fd_sc_hd__clkbuf_4 -buf_list sky130_fd_sc_hd__clkbuf_4

# Save CTS+placed DEF as fallback
write_def gds/axi4_lite_slave_cts.def

global_route
write_guides gds/axi4_lite_slave.route_guide

# Try detailed_route with pin access / via bottom layer hint
if { [catch {
  detailed_route -via_in_pin_bottom_layer met1 -droute_end_iter 1
} err] } {
  puts "DRT_WARN: "
  write_def gds/axi4_lite_slave_routed.def
} else {
  write_def gds/axi4_lite_slave_routed.def
  puts "AXI_OPENROAD_PNR_DONE"
}

write_verilog synth/axi4_lite_post_pnr.v
report_checks -path_delay max > pd/timing_max.rpt
report_checks -path_delay min > pd/timing_min.rpt
