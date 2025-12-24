# Formality DFT Verification Script
# Version 1.1 - Enhanced 

##############################################
# 1. Environment Setup
##############################################
set STD_CELLS_DIR "/home/IC/standard_cell"
set RTL_DIR       "/home/IC/Ahmed_Ashour/slave/ASIC_PART/formality"
set GATE_NETLIST  "/home/IC/Ahmed_Ashour/slave/ASIC_PART/STA/reports/golden_wrapper_netlist.v"
set SVF_FILE      "/home/IC/Ahmed_Ashour/slave/ASIC_PART/STA/golden_wrapper.svf"
set REPORT_DIR    "/home/IC/Ahmed_Ashour/slave/ASIC_PART/formality/formality_reports"
set TOP_DESIGN "golden_wrapper"
file mkdir $REPORT_DIR

##############################################
# 2. Library Setup
##############################################
set LIB_TT "${STD_CELLS_DIR}/scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set LIB_FF "${STD_CELLS_DIR}/scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"
set LIB_SS "${STD_CELLS_DIR}/scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"

set target_library [list $LIB_TT $LIB_FF $LIB_SS]
set link_library   [list * $LIB_TT $LIB_FF $LIB_SS]


# Synopsys setup variable
set synopsys_auto_setup true
##############################################
# 3. Load SVF Guidance File
##############################################
set_svf $SVF_FILE

##############################################
# 4. Read Reference (RTL) Design
##############################################
read_verilog -container Ref [glob ${RTL_DIR}/*.v]

set_reference_design $TOP_DESIGN
set_top $TOP_DESIGN


##############################################
# 5. Read Implementation (Gate-Level) Design
##############################################
read_verilog -container Imp -netlist $GATE_NETLIST
read_db -container Imp [list $LIB_TT $LIB_FF $LIB_SS]
set_implementation_design $TOP_DESIGN
set_top $TOP_DESIGN

##############################################
# 6. DFT-Specific Setup
##############################################
# Set test mode constants
# set_constant -type port r:/WORK/top/test_mode 0
# set_constant -type port i:/WORK/top/test_mode 0

# # Handle scan signals
# set_constant -type port r:/WORK/top/SE 0
# set_constant -type port i:/WORK/top/SE 0

# # Configure scan clocks
# set_dont_verify_points -type clock i:/WORK/top/scan_clk

##############################################
# 7. Advanced Matching Setup
##############################################
# Scan chain specific matching
# verify_scan_chains -auto_setup -verbose

# Handle potential naming changes
# set_user_match -type port "test_si*" "SI*"
# set_user_match -type port "test_so*" "SO*"
# set_user_match -type port "scan_en"  "SE"

##############################################
# 8. Run Verification
##############################################
match

set verification_passed [verify]
if {!$verification_passed} {
    puts "INFO: Starting detailed failure analysis..."
    
    # Generate detailed debug reports
    report_failing_points -verbose > $REPORT_DIR/failing_points_detail.rpt
    report_scan_chains -failing > $REPORT_DIR/failing_scan_chains.rpt
    
    # Launch GUI for debugging if needed
    start_gui
} else {
    puts "INFO: Verification PASSED successfully"
}

##############################################
# 9. Comprehensive Reporting
##############################################
# Standard reports
report_passing_points > $REPORT_DIR/passing_points.rpt
report_failing_points > $REPORT_DIR/failing_points.rpt
report_aborted_points > $REPORT_DIR/aborted_points.rpt
report_unverified_points > $REPORT_DIR/unverified_points.rpt

# # DFT-specific reports
# report_scan_chains -verbose > $REPORT_DIR/scan_chains.rpt
# report_black_boxes > $REPORT_DIR/black_boxes.rpt
# report_constants > $REPORT_DIR/constants.rpt

# Save session for future debugging
save_session $REPORT_DIR/fm_dft_session

puts "Formality DFT verification completed. Reports available in: $REPORT_DIR"
