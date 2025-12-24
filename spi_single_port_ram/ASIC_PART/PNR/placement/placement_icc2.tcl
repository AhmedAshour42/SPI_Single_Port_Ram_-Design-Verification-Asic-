# Create directories if they do not exist
sh mkdir -p reports
sh mkdir -p outputs


#  to run it icc2_shell -f placement_icc2.tcl > placement.log 2>&1
# ================================================ #
# ================== Start_Step ================== #
# ================================================ #

set design spi_slave_spR
set SETUP_PATH /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/PNR/Setup
# Remove stale lock file
sh rm -f $SETUP_PATH/${design}.dlib/PP_DONE/design.ndm.lock

open_block $SETUP_PATH/${design}.dlib:PP_DONE.design
copy_block -from_block ${design}.dlib:PP_DONE.design -to_block ${design}_pl
current_block ${design}_pl.design
start_gui





# ================================================ #
# ================= def file read ================ #
# ================================================ # 
read_def /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.def
check_design -checks pre_placement_stage > reports/check_pre_placement.rpt

# ================================================ #
# ============== Placement OPtion  =============== #
# ================================================ #
#set_app_option  -name place.coarse.congestion_driven_max_util -value 0.6
#set_app_options -name place.coarse.max_density -value 0.2
#set_app_options -name place.coarse.target_routing_density -value 0.6
set_app_options -name opt.common.user_instance_name_prefix -value "PLACE_"
set_app_options -name opt.common.max_fanout   -value 10  
set_app_options -name opt.tie_cell.max_fanout -value 10

# set_app_options -name place.coarse.enable_tie_cell_opt_after_plc true  ; # automatically insert tie cell 

report_app_options > reports/Placement_option.rpt
# ================================================ #
# ================= Spare cells  ================= #
# ================================================ #
# --- Get library cells to insert as spare cells 
get_lib_cell */NA*
get_lib_cell */IN*
get_lib_cell */IBU*
get_lib_cell */XO*


# --- add spare cells without legalized 
add_spare_cells -cell_name SpareCell \
				-lib_cell "*/NAND2X2 */INVX2  */XOR2X1" \
				-num_instances 25				
# --- Spread spare cells by randmization 
spread_spare_cells -cells [get_cells Spare*] -random_distribution

# --- legalized Sparecells 
place_eco_cells -cells [get_cells Spare*] -legalize_only

# ---  set variables 
set spare_cells [get_cells Spare*]
# ================================================ #
# ================== Tie cells  ================== #
# ================================================ #
# -- Tie-High  
set_attribute [get_lib_cells saed90nm_max/TIEH] dont_use false  
set_attribute [get_lib_cells saed90nm_max/TIEH] dont_touch false
set_lib_cell_purpose -include all {saed90nm_max/TIEH}

# set_attribute [get_lib_cells saed90nm_max/TIEH] dont_touch false
# -- Tie-Low 
set_attribute [get_lib_cells saed90nm_max/TIEL] dont_use false  
set_attribute [get_lib_cells saed90nm_max/TIEL] dont_touch false
set_lib_cell_purpose -include all {saed90nm_max/TIEL}
# -- Add cells 
add_tie_cells -objects $spare_cells \
			  -tie_low_lib_cells  saed90nm_max/TIEL \
			  -tie_high_lib_cells saed90nm_max/TIEH \
		          -legalize
	

# ---  Prevents ICC2 optimization from modifying, removing.
set_dont_touch $spare_cells
# --- Locks the placement location of those spare cells so ICC2 does not move them during placement optimizations.
set_fixed_objects $spare_cells

# ================================================ #
# ================ Connect_Cells  ================ #
# ================================================ #
connect_pg_net -net "VDD" [get_pins -hierarchical "*/VDD*"]
connect_pg_net -net "VSS" [get_pins -hierarchical "*/VSS"]
check_pg_drc  > reports/drc_spare_cells_steps.rpt

# ================================================ #
# ============== Detailed Placement ============== #
# ================================================ #

# --- Detailed Placement divided to { Coarse placment , legalized placement  } 

# -- Performs coarse {approximate locations for cells, Cells overlap,No logic optimization }
# --- buffering_aware_timing_driven :  model that estimates the effects of buffering long nets and high fanout nets later in the flow.
#create_placement -effort high  -congestion -congestion_effort  high   -incremental
create_placement  -effort high  \
				  -timing_driven -buffering_aware_timing_driven \
				  -congestion -congestion_effort  medium   -incremental

# --- Legalized placement each  illegal cell will be legal location 
legalize_placement  -incremental 
check_pg_drc  > reports/drc_legalized.rpt


# ================================================ #
# ============ Placement Optimization ============ #
# ================================================ #
# --- initial_place, initial_drc, initial_opto, final_place, and final_opto.
place_opt 
check_pg_drc > reports/drc_final_opto.rpt
# --- congestion is found to be a problem after placement and optimization It can improve 
refine_opt
check_pg_drc > reports/drc_refine_opto.rpt


# ================================================ #
# ================ Connect_Cells  ================ #
# ================================================ #
connect_pg_net -net "VDD" [get_pins -hierarchical "*/VDD*"]
connect_pg_net -net "VSS" [get_pins -hierarchical "*/VSS"]
 check_pg_drc > reports/check_connect_cell.rpt


# ================================================ #
# =================== Reports ==================== #
# ================================================ #
check_legality -verbose  > reports/legality.rpt
check_routability   > reports/routeability.rpt
report_utilization > reports/utilization.rpt
check_pg_drc  > reports/drc_final.rpt
report_design > reports/design.rpt
report_cell   > reports/cells.rpt
report_qor    > reports/qor.rpt
report_timing > reports/timing.rpt

# ================================================ #
# =================== End_Step =================== #
# ================================================ #
write_def       outputs/${design}.def
write_verilog   -include {all} outputs/${design}.v
write_sdc       -output outputs/${design}.sdc
save_block -as PL_DONE
