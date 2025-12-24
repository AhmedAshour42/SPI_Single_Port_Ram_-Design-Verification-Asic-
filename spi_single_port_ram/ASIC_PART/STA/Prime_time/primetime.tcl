# ============================================================================
# PrimeTime STA Script
# File      : primetime.tcl
# Design    : spi_slave_spR
# Tool      : Synopsys PrimeTime
# ============================================================================

##############################################
# 1. Paths & Design Setup
##############################################
set STD_CELLS_DIR "/home/ICer/Downloads/Lib/synopsys/models"
set RTL_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/Designs"
set REPORT_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/STA/Prime_time/reports"
set OUT_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/STA/outputs"

set TOP_DESIGN "spi_slave_spR"
set NETLIST_FILE "$OUT_DIR/spi_slave_spR_netlist.v"
set SDC_FILE      "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/STA/SDC.tcl"
set SVF_FILE "$OUT_DIR/spi_slave_spR.svf"

file mkdir $REPORT_DIR
file mkdir $OUT_DIR

##############################################
# 2. Technology Libraries
##############################################
set LIB_TYP     "${STD_CELLS_DIR}/saed90nm_typ.db"
set LIB_MIN     "${STD_CELLS_DIR}/saed90nm_min.db"
set LIB_MAX     "${STD_CELLS_DIR}/saed90nm_max.db"

set target_library [list $LIB_TYP $LIB_MIN $LIB_MAX]
set link_library   [concat * $target_library]

##############################################
# 3. Read Netlist
##############################################
read_verilog $NETLIST_FILE

current_design $TOP_DESIGN
link

puts "INFO: Netlist loaded and design linked successfully."

##############################################
# 4. Read Timing Constraints
##############################################
read_sdc $SDC_FILE
puts "INFO: SDC constraints loaded successfully."

##############################################
# 5. PrimeTime Sanity Checks
##############################################
# Timing graph check
check_timing > "$REPORT_DIR/pt_check_timing.rpt"

# Design hierarchy
report_design > "$REPORT_DIR/pt_design.rpt"

# Clock info
report_clocks > "$REPORT_DIR/pt_clocks.rpt"

# Input / Output timing
set inputs [get_ports -filter "direction == in"]
report_timing -from $inputs -max_paths 5 > "$REPORT_DIR/pt_inputs.rpt"

set outputs [get_ports -filter "direction == out"]
report_timing -to $outputs -max_paths 5 > "$REPORT_DIR/pt_outputs.rpt"

# Constraints report
report_constraints > "$REPORT_DIR/pt_constraints.rpt"


##############################################
# 6. Timing Reports
##############################################
# Max delay (setup)
report_timing -delay max -max_paths 20 > "$REPORT_DIR/pt_setup.rpt"

# Min delay (hold)
report_timing -delay min -max_paths 20 > "$REPORT_DIR/pt_hold.rpt"

# Violated paths (setup)
report_timing -delay max -slack_lesser_than 0 -max_paths 20 > "$REPORT_DIR/pt_violated_setup.rpt"

# Violated paths (hold)
report_timing -delay min -slack_lesser_than 0 -max_paths 20 > "$REPORT_DIR/pt_violated_hold.rpt"

##############################################
# 7. Save Outputs
##############################################
##############################################
# 7. Save Outputs
##############################################
# Save SDC (for next stage)
write_sdc -version 2.1 "$OUT_DIR/spi_slave_spR_pt.sdc"


##############################################
# 8. Launch GUI
##############################################
gui_start

