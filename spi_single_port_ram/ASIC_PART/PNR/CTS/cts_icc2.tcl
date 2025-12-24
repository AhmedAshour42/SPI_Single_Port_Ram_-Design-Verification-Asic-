############################################################
# ICC2 CTS SCRIPT - spi_slave_spR
# Stage    : Clock Tree Synthesis
# Tool     : Synopsys ICC2
############################################################
# To run:  To run it icc2_shell -f cts_icc2.tcl > cts.log 2>&1

# Create directories if they do not exist
sh mkdir -p reports
sh mkdir -p outputs

set DESIGN spi_slave_spR
set SETUP_PATH /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/PNR/Setup

# Open previous Placement block
open_block $SETUP_PATH/${DESIGN}.dlib:PL_DONE.design
copy_block -from_block ${DESIGN}.dlib:PL_DONE.design -to_block CTS_DONE
current_block CTS_DONE.design

start_gui

# ================= Pre-CTS Checks ====================== #
check_design -checks pre_clock_tree_stage > reports/check_Pre-CTS.rpt

set_ignored_layers -max_routing_layer M9 -min_routing_layer M1 -verbose
remove_clock_tree_options -all -target_skew -target_latency 

# Clock sources report
report_clocks > reports/clck_pre_cts.rpt
report_clock_qor -type structure > reports/report_clock_qor.rpt

# ================= Input Transitions ==================== #
set_input_transition -rise 0.3 {clk scan_clk}
set_input_transition -fall 0.2 {clk scan_clk}

# ================= Clock Exceptions ==================== #
set_lib_cell_purpose -exclude cts [get_lib_cells -of [get_cells *]]

# ================= CTS Cells =========================== #
set_lib_cell_purpose -include cts */INVX2
set_lib_cell_purpose -include cts */INVX4
set_lib_cell_purpose -include cts */INVX8
set_lib_cell_purpose -include cts */INVX16

# ================= Skew & Latency ====================== #
set_clock_tree_options -target_skew 0.01
set_clock_tree_options -target_latency 0.5

# ================= Non-Default Rules (NDR) ============== #
create_routing_rule clk_network_NDR -multiplier_spacing 2 -multiplier_width 2
set_clock_routing_rules -net_type root -rules clk_network_NDR -max_routing_layer M9 -min_routing_layer M3
set_clock_routing_rules -net_type internal -rules clk_network_NDR -max_routing_layer M9 -min_routing_layer M3
set_clock_routing_rules -net_type sink -default_rule -max_routing_layer M9 -min_routing_layer M3

report_routing_rules -verbose > reports/cts_routing_rules.rpt
report_clock_routing_rules > reports/cts_clock_routing_rules.rpt

# ================= DRC / Options ======================== #
set_max_transition -clock_path 0.100 [get_clocks]
set_app_options -as_user_default -list {cts.common.max_fanout 25}
set_app_options -name cts.common.user_instance_name_prefix -value "CTS_"

# ================= Clock Reconvergence ================= #
set_app_options -name time.remove_clock_reconvergence_pessimism -value true
report_clock_settings > reports/cts_clk_setting.rpt

# ================= Clock Optimization ================== #
clock_opt -from build_clock -to build_clock
clock_opt -from route_clock -to route_clock
clock_opt -from route_clock -to final_opto

# ================= Connect PG Nets ===================== #
connect_pg_net -net "VDD" [get_pins -hierarchical "*/VDD*"]
connect_pg_net -net "VSS" [get_pins -hierarchical "*/VSS"]
check_pg_drc > reports/pg_drc_final.rpt
check_routes -drc true > reports/DRC.rpt

# ================= Reports ============================= #
report_clock_tree_options  > reports/clock_tree_options.rpt
report_ports -verbose [get_ports *clk*] > reports/cts_ports.rpt
report_utilization -verbose > reports/utilization.rpt
report_design > reports/design.rpt
report_cell   > reports/cells.rpt
report_qor    > reports/qor.rpt
report_timing -delay_type min -nosplit > reports/timing_min.rpt
report_timing -delay_type max -nosplit > reports/timing_max.rpt

# ================= Save CTS Block ====================== #
write_def       outputs/${DESIGN}.def
write_verilog   -include {all} outputs/${DESIGN}.v
write_sdc       -output outputs/${DESIGN}.sdc
save_block -as CTS_DONE

