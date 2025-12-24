# ============================================================================ 
# PrimeTime STA Script for DFT Scan-Inserted Design
# Design    : spi_slave_spR_scan
# Tool      : Synopsys PrimeTime
# ============================================================================
########### to run it pt_shell -f primetime.tcl > primetime_run.log 2>&1

# ====================== 1. Paths & Design Setup =============================
set STD_CELLS_DIR "/home/ICer/Downloads/Lib/synopsys/models"
set NETLIST_DIR  "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist"
set REPORT_DIR   "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/primetime/reports"
set OUT_DIR      "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/primetime/outputs"

set TOP_DESIGN "spi_slave_spR"
set NETLIST_FILE "$NETLIST_DIR/spi_slave_spR_scan.v"
set SDC_FILE     "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/SDC.tcl"
set SVF_FILE     "$OUT_DIR/${TOP_DESIGN}.svf"

# Make directories if not exist
file mkdir $REPORT_DIR
file mkdir $OUT_DIR
puts "INFO: Directories created and paths set."

# ====================== 2. Technology Libraries ============================
set LIB_TYP "${STD_CELLS_DIR}/saed90nm_typ.db"
set LIB_MIN "${STD_CELLS_DIR}/saed90nm_min.db"
set LIB_MAX "${STD_CELLS_DIR}/saed90nm_max.db"

set target_library [list $LIB_TYP $LIB_MIN $LIB_MAX]
set link_library   [concat * $target_library]


puts "INFO: Technology libraries loaded."

# ====================== 3. Read Netlist & Link =============================
read_verilog $NETLIST_FILE 
current_design $TOP_DESIGN
link
puts "INFO: DFT scan netlist loaded and design linked successfully."


# ====================== 5. Read Timing Constraints =========================
# Optional: source SDC if matches port names
if {[file exists $SDC_FILE]} {
    source $SDC_FILE
    puts "INFO: SDC constraints loaded successfully."
} else {
    puts "WARNING: SDC file not found, skipping."
}

# ====================== 6. PrimeTime Sanity Checks =========================
check_timing > "$REPORT_DIR/pt_check_timing.rpt"
report_design > "$REPORT_DIR/pt_design.rpt"
report_clocks > "$REPORT_DIR/pt_clocks.rpt"

set inputs [get_ports -filter "direction == in"]
report_timing -from $inputs -max_paths 5 > "$REPORT_DIR/pt_inputs.rpt"

set outputs [get_ports -filter "direction == out"]
report_timing -to $outputs -max_paths 5 > "$REPORT_DIR/pt_outputs.rpt"

report_constraints > "$REPORT_DIR/pt_constraints.rpt"
puts "INFO: Sanity checks complete."

# ====================== 7. Timing Reports =================================
report_timing -delay max -max_paths 20 > "$REPORT_DIR/pt_setup.rpt"
report_timing -delay min -max_paths 20 > "$REPORT_DIR/pt_hold.rpt"
report_timing -delay max -slack_lesser_than 0 -max_paths 20 > "$REPORT_DIR/pt_violated_setup.rpt"
report_timing -delay min -slack_lesser_than 0 -max_paths 20 > "$REPORT_DIR/pt_violated_hold.rpt"
puts "INFO: Timing reports generated."

# ====================== 8. Save Outputs ===================================
write_sdc -version 2.1 "$OUT_DIR/${TOP_DESIGN}_pt.sdc"
puts "INFO: SDC file saved for next stage: $OUT_DIR/${TOP_DESIGN}_pt.sdc"

# Optionally write SVF or other reports
# write_svf "$SVF_FILE"

# ====================== 9. Launch GUI (Optional) ==========================
gui_start
puts "INFO: PrimeTime GUI started. Ready for interactive analysis."

# ====================== 10. Summary =======================================
puts "INFO: PrimeTime STA flow for DFT scan design completed successfully!"
puts "Reports in: $REPORT_DIR"
puts "Outputs in: $OUT_DIR"

