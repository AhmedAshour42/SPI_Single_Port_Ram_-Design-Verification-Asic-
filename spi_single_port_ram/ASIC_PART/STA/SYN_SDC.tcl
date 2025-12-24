#=====================  to run       === dc_shell -f SYN_SDC.tcl | tee dc_run.log
#===========================================================================



# ============================================================================
# SECTION 1: SETUP PATHS AND DIRECTORIES


# ============================================================================
# Define paths using variables for easy modification
set STD_CELLS_DIR "/home/ICer/Downloads/Lib/synopsys/models"
set RTL_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/Designs"
set REPORT_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/STA/reports"
set OUT_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/STA/outputs"
set TOP_DESIGN "spi_slave_spR"
set SDC_FILE      "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/STA/SDC.tcl"

# Create report directory if it doesn't exist
file mkdir $REPORT_DIR
puts "Report directory: $REPORT_DIR"
file mkdir $OUT_DIR
puts "Report directory: $OUT_DIR"
file


# ============================================================================
# SECTION 2: TECHNOLOGY LIBRARIES SETUP
# ============================================================================
# SAED90nm libraries (max_hvt for setup, min for hold, etc.)

set LIB_TYP "${STD_CELLS_DIR}/saed90nm_typ.db"
set LIB_MIN "${STD_CELLS_DIR}/saed90nm_min.db"
set LIB_MAX "${STD_CELLS_DIR}/saed90nm_max.db"

# Set target and link libraries (multi-corner)
set target_library [list  $LIB_TYP $LIB_MIN $LIB_MAX]
set link_library [concat * $target_library]
# set symbol_library "generic.sdb"  ;# Uncomment if available

# Set units (match SAED library: ns, pF, etc.)
set_units -time ns -capacitance pF -resistance kOhm -voltage V -current mA -power mW


# Report loaded libraries
puts "========================================"
puts "LIBRARIES LOADED:"
puts " Typical: $LIB_TYP"
puts " Min: $LIB_MIN"
puts " Max: $LIB_MAX"
puts "========================================"

# ============================================================================
# SECTION 3: DESIGN READ AND ELABORATION
# ============================================================================
# Set SVF for formal verification (e.g., Formality)
set_svf $TOP_DESIGN.svf

# Analyze RTL files (Verilog)
puts "Analyzing RTL files from: $RTL_DIR"
analyze -format verilog [glob ${RTL_DIR}/*.v]

# Elaborate top design
elaborate $TOP_DESIGN
current_design $TOP_DESIGN

# Report elaboration stats
puts "========================================"
puts "DESIGN ELABORATED:"
puts " Design: [get_object_name [current_design]]"
puts " Cells: [sizeof_collection [get_cells *]]"
puts " Ports: [sizeof_collection [get_ports *]]"
puts "========================================"

# ============================================================================
# SECTION 4: DESIGN LINKING AND CHECKING
# ============================================================================
# Link design (resolve references)
link
if {[link] != 1} {
    puts "Error: Design linking failed!"
    exit 1
}

# Check design for issues (unresolved refs, etc.)
check_design > "${REPORT_DIR}/check_design.rpt"
check_design -summary

#===========================================================================
# SECTION 5: SYNTHESIS (SDC)
#===========================================================================

if {[file exists $SDC_FILE]} {

    source $SDC_FILE

    puts "Successfully loaded constraints from: $SDC_FILE"

} else {

    puts "Error: SDC file not found at $SDC_FILE"

    exit

}



# ============================================================================
# SECTION 6: SYNTHESIS (For Design Compiler)
# ============================================================================

# Incremental compile to fix violations
compile -map_effort high -incremental


##################### Close Formality Setup file ###########################

set_svf -off

############################################################################

# ============================================================================
# SECTION 7: REPORTS (Comprehensive STA Reports)
# ============================================================================
# Clock and port reports
report_clock -skew -attributes > "${REPORT_DIR}/clocks.rpt"
report_port -verbose > "${REPORT_DIR}/ports.rpt"
report_case_analysis > "${REPORT_DIR}/case_analysis.rpt"

# Timing reports (setup/hold, full and violated)
report_timing -delay max -max_paths 100 -significant_digits 4 -path_type full_clock_expanded > "${REPORT_DIR}/setup_timing.rpt"
report_timing -delay min -max_paths 100 -significant_digits 4 -path_type full_clock_expanded > "${REPORT_DIR}/hold_timing.rpt"
report_timing -delay max -slack_lesser_than 0 -max_paths 100 -significant_digits 4 > "${REPORT_DIR}/violated_setup.rpt"
report_timing -delay min -slack_lesser_than 0 -max_paths 100 -significant_digits 4 > "${REPORT_DIR}/violated_hold.rpt"

# Path-specific reports (input-reg, reg-output, reg-reg)
set reg_cells [get_cells -hierarchical -filter "is_sequential==true"]
set reg_data_pins [get_pins -of_objects $reg_cells -filter "direction==in && (name==D || name==SI)"]  ;# Handle scan-enabled FFs
set reg_output_pins [get_pins -of_objects $reg_cells -filter "direction==out && name==Q"]

report_timing -delay max -from [all_inputs] -to $reg_data_pins -max_paths 5 > "${REPORT_DIR}/input2reg.rpt"
report_timing -delay max -from $reg_output_pins -to [all_outputs] -max_paths 5 > "${REPORT_DIR}/reg2output.rpt"
report_timing -delay max -from $reg_output_pins -to $reg_data_pins -max_paths 5 > "${REPORT_DIR}/reg2reg.rpt"

# Constraint and violation reports
report_constraint -all_violators -verbose > "${REPORT_DIR}/constraint_violators.rpt"
report_constraint -all -verbose > "${REPORT_DIR}/all_constraints.rpt"

# Clock and exception reports
report_clock_gating > "${REPORT_DIR}/clock_gating.rpt"
report_clock_timing -type latency > "${REPORT_DIR}/clock_latency.rpt"

# Design stats
report_path_group > "${REPORT_DIR}/path_groups.rpt"
report_design > "${REPORT_DIR}/design_stats.rpt"
report_hierarchy > "${REPORT_DIR}/hierarchy.rpt"
report_reference -hierarchy > "${REPORT_DIR}/cell_references.rpt"
check_design > "${REPORT_DIR}/design_checks.rpt"
check_timing > "${REPORT_DIR}/timing_checks.rpt"

# ============================================================================
# SECTION 8: OUTPUT FILES
# ============================================================================
# Save synthesized design
write -format ddc -hierarchy -output "${OUT_DIR}/spi_slave_spR.ddc"

# Save SDC and netlist
write_sdc -version 2.1 "${OUT_DIR}/spi_slave_spR.sdc"
write -format verilog -hierarchy -output "${OUT_DIR}/spi_slave_spR_netlist.v"

# Exit on timing errors (optional)
if {[sizeof_collection [get_timing_paths -slack_lesser_than 0]] > 0} {
    puts "Warning: Timing violations exist! Check reports."
} else {
    puts "Synthesis and STA Complete! No violations."
}
