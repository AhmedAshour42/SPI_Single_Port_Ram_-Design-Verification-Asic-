############################################################
# ICC2 POWERPLANE SCRIPT
# Design   : Slave
# Stage    : Power Planning
# Tool     : Synopsys ICC2
############################################################

############ To run it icc2_shell -f cts_icc2.tcl > cts.log 2>&1

# Create directories if they do not exist
sh mkdir -p reports
sh mkdir -p outputs

set DESIGN Slave
set SETUP_PATH /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/PNR/Setup
# Remove stale lock file
#sh rm -f $SETUP_PATH/${DESIGN}.dlib/PL_DONE/design.ndm.lock

# Open previous floorplan block
open_block $SETUP_PATH/${DESIGN}.dlib:PL_DONE.design
copy_block -from_block ${DESIGN}.dlib:PL_DONE.design -to_block PL_DONE
current_block PL_DONE.design

start_gui

# ================================================ #
# =================== Pre-CTS ==================== #
# ================================================ # 
# --- Check design placment ,congestion .. 
check_design -checks pre_clock_tree_stage > reports/check_Pre-CTS.rpt
# --- Reset all option and configration for skew and latency 
set_ignored_layers -max_routing_layer M9 -min_routing_layer M1 -verbose
remove_clock_tree_options -all -target_skew -target_latency 
# --- Clock sources  
report_clocks > reports/clck_pre_cts
report_clock_qor -type structure > reports/report_clock_qor.rpt

# ================================================ #
# ================= Transitions ================== #
# ================================================ # 
# set_driving_cell -lib_cell */*_BUF_2 -pin Z [get_ports clk_i]
set_input_transition -rise 0.3 {clk scan_clk}
set_input_transition -fall 0.2 {clk scan_clk}
# ================================================ #
# ============== Clock_Exceptions ================ #
# ================================================ # 
set_lib_cell_purpose -exclude cts [get_lib_cells -of [get_cells *]]

# ================================================ #
# ================= CTS_Cells ==================== #
# ================================================ #
# ----- Prefred ( High drive strength and INV Cells )
# ----- INV Prefred to resisitance of wire interconnect and trainstions  
set_lib_cell_purpose -include cts */INVX2 ; # This prefred Cell high Drive strength  
set_lib_cell_purpose -include cts */INVX4
set_lib_cell_purpose -include cts */*INVX8 ;   
set_lib_cell_purpose -include cts */*INVX16 ;
# ================================================ #
# ================ Skew & Latency ================ #
# ================================================ # 
set_clock_tree_options -target_skew 0.01  
set_clock_tree_options -target_latency 0.5

# ================================================ #
# ====================== NDR ===================== #
# ================================================ #
# defines non-default routing rules in the design.
create_routing_rule clk_network_NDR -multiplier_spacing 2 -multiplier_width 2
# ----- root:from port to first buffer  
set_clock_routing_rules -net_type root -rules clk_network_NDR -max_routing_layer M9 -min_routing_layer M3
# ----- internal : from first buffer to last buffer before sink   
set_clock_routing_rules -net_type internal -rules clk_network_NDR -max_routing_layer M9 -min_routing_layer M3
# ----- Sink >> from last buffer to sink(leaf) without NDR     
set_clock_routing_rules -net_type sink -default_rule -max_routing_layer M9 -min_routing_layer M3

# over all Rules 		
report_routing_rules -verbose 
# Special Clock net all Rules 
report_clock_routing_rules


# ================================================ #
# ================== DRC/Options ================= #
# ================================================ #
set_max_transition -clock_path 0.100 [get_clocks ]
set_app_options -as_user_default -list {cts.common.max_fanout 25}
set_app_options -name cts.common.user_instance_name_prefix -value "CTS_"
# ================================================ #
# ====================== CRP ===================== #
# ================================================ # 
# --- To reduce On-Chip Variation (OCV) effects, clock trees try to share as many buffers as possible. 
set_app_options -name time.remove_clock_reconvergence_pessimism -value true
report_clock_settings

# ================================================ #
# ====================== Opt ===================== #
# ================================================ # 

clock_opt -from build_clock -to build_clock

clock_opt -from route_clock -to route_clock

clock_opt -from route_clock -to final_opto
# ================================================ #
# ================== Connect_PG ================== #
# ================================================ # 
sizeof_collection [get_cells "CTS_*"]
connect_pg_net -net "VDD" [get_pins -hierarchical "*/VDD*"]
connect_pg_net -net "VSS" [get_pins -hierarchical "*/VSS"]
check_pg_drc
check_routes -drc true
# ================================================ #
# =================== Reports ==================== #
# ================================================ #
report_clock_tree_options  > reports/clock_tree_options.rpt
report_routing_rules -verbose > reports/cts_routing_rules.rpt
report_clock_routing_rules > reports/cts_clock_routing_rules.rpt
report_ports -verbose [get_ports *clk*] > reports/cts_ports.rpt
report_clock_settings > reports/cts_clk_setting.rpt
report_utilization -verbose > reports/utilization.rpt
check_pg_drc  > reports/pg_drc_final.rpt
check_routes -drc true > reports/DRC.rpt
report_design > reports/design.rpt
report_cell   > reports/cells.rpt
report_qor    > reports/qor.rpt
report_timing -delay_type min -nosplit > reports/timing_min.rpt
report_timing -delay_type max -nosplit > reports/timing_max.rpt
# ================================================ #
# =================== End_Step =================== #
# ================================================ #

write_def       outputs/${DESIGN}.def
write_verilog   -include {all} outputs/${DESIGN}.v
write_sdc       -output outputs/${DESIGN}.sdc
save_block -as CTS_DONE

