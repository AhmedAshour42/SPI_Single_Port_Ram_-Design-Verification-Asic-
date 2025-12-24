# PrimeTime Analysis Script with UPF (pt.tcl)
# This script is for Synopsys PrimeTime. Assumes synthesized netlist from DC or DFT netlist from $NETLIST_DIR.
# Performs timing and power analysis with UPF.
########3 To run it pt_shell -f dc_power.tcl | tee pt_output.log

############################################################
# 1. PATH SETUP
############################################################
set DESIGN_NAME spi_slave_spR
set BASE_PATH "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/Power_UPF"
set RTL_DIR "$BASE_PATH/Designs"
set UPF_DIR "$BASE_PATH"
set REPORT_DIR "$BASE_PATH/reports"
set OUT_DIR "$BASE_PATH/outputs"
set LIB_DIR "/home/ICer/Downloads/Lib/synopsys/models"
set NETLIST_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist"
set NETLIST_FILE "$NETLIST_DIR/spi_slave_spR_scan.v"
set SDC_FILE "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/SDC.tcl"

file mkdir $REPORT_DIR
file mkdir $OUT_DIR

############################################################
# 2. TECHNOLOGY LIBRARIES
############################################################
set LIB_TYP "${LIB_DIR}/saed90nm_typ.db"
set LIB_MIN "${LIB_DIR}/saed90nm_min.db"
set LIB_MAX "${LIB_DIR}/saed90nm_max.db"

set target_library [list $LIB_TYP $LIB_MIN $LIB_MAX]
set link_library   [concat * $target_library]

############################################################
# 3. READ NETLIST
############################################################
# Use synthesized or post-DFT netlist
read_verilog $NETLIST_FILE 
current_design $DESIGN_NAME
link_design

############################################################
# 4. LOAD UPF
############################################################
load_upf $UPF_DIR/power_UPF.upf

############################################################
# 5. READ PARASITICS AND CONSTRAINTS
############################################################
source $SDC_FILE

############################################################
# 7. POWER ANALYSIS SETUP
############################################################
# Enable power analysis
set power_enable_analysis true

# Set power analysis mode (optional but recommended)
set power_analysis_mode averaged

# Set switching activity
set_switching_activity -toggle_rate 0.1 -static_probability 0.5 [all_inputs]

############################################################
# 8. UPDATE TIMING
############################################################
update_timing

############################################################
# 9. GET POWER ELEMENTS
############################################################
set power_domains      [get_power_domains]
set power_switches     [get_power_switches]
set supply_nets        [get_supply_nets]
set supply_ports       [get_supply_ports]
set supply_sets        [get_supply_sets]

# Print power domain info
foreach pd $power_domains {
    puts "Power Domain: [get_attribute $pd name], Scope: [get_attribute $pd scope]"
}

############################################################
# 10. POWER REPORTS
############################################################
report_power -hierarchy > $REPORT_DIR/pt_power.rpt
report_power_domain > $REPORT_DIR/pt_power_domain.rpt
report_power_network > $REPORT_DIR/pt_power_network.rpt
report_power_pin_info [get_cells -hierarchical] > $REPORT_DIR/pt_power_pin_info.rpt
report_power_switch > $REPORT_DIR/pt_power_switch.rpt
report_supply_net > $REPORT_DIR/pt_supply_net.rpt
report_supply_set > $REPORT_DIR/pt_supply_set.rpt

############################################################
# 11. QoR REPORT
############################################################
report_qor > $REPORT_DIR/pt_qor.rpt

############################################################
# 12. CHECKS
############################################################
check_timing > $REPORT_DIR/pt_check_timing.rpt
check_timing -include supply_net_voltage -verbose > $REPORT_DIR/pt_check_timing_supply_voltage.rpt
check_timing -include unconnected_pg_pins > $REPORT_DIR/pt_check_unconnected_pg_pins.rpt
check_timing -include signal_level > $REPORT_DIR/pt_check_signal_level.rpt
check_timing -verbose -include signal_level > $REPORT_DIR/pt_check_signal_level_verbose.rpt

start_gui

############################################################
# 13. EXIT
############################################################
#quit

