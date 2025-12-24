# ============================================================================
# DFT SCRIPT FOR spi_slave_spR DESIGN - KITCHEN EDITION 🍳
# ============================================================================
# Recipe: dc_shell -f DFT.tcl -output_log_file dft.log
# Cooking time: Varies with design size
# Serves: All DFT engineers

# ====================== SECTION 1: GATHER INGREDIENTS (SETUP) ======================
set STD_CELLS_DIR "/home/ICer/Downloads/Lib/synopsys/models"
set RTL_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/Designs"
set REPORT_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/reports"
set TOP_DESIGN "spi_slave_spR"
set SDC_FILE "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/SDC.tcl"
set NETLIST_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist"
set PATTERN_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/patterns"

# Prepare cooking stations
file mkdir $REPORT_DIR
file mkdir $NETLIST_DIR
file mkdir $PATTERN_DIR
puts "========================================"
puts "KITCHEN SETUP COMPLETE 🍽️"
puts " Recipe book: $REPORT_DIR"
puts " Plated dishes: $NETLIST_DIR"
puts " Secret sauce: $PATTERN_DIR"
puts "========================================"

# ====================== SECTION 2: SPICE RACK (LIBRARIES) ======================
set LIB_TYP "${STD_CELLS_DIR}/saed90nm_typ.db"
set LIB_MIN "${STD_CELLS_DIR}/saed90nm_min.db"
set LIB_MAX "${STD_CELLS_DIR}/saed90nm_max.db"

set target_library [list $LIB_TYP $LIB_MIN $LIB_MAX]
set link_library [concat * $target_library]

set_units -time ns -capacitance pF -resistance kOhm -voltage V -current mA -power mW

puts "========================================"
puts "SPICES READY 🌶️"
puts " Regular spice: $LIB_TYP"
puts " Mild spice: $LIB_MIN"
puts " Extra hot: $LIB_MAX"
puts "========================================"

# ====================== SECTION 3: CHOPPING VEGETABLES (ELABORATE) ======================
set_svf ${TOP_DESIGN}.svf

puts "Chopping RTL vegetables from: $RTL_DIR"
analyze -format verilog [glob ${RTL_DIR}/*.v]

elaborate $TOP_DESIGN
current_design $TOP_DESIGN

puts "========================================"
puts "VEGETABLES CHOPPED ✂️"
puts " Main dish: [get_object_name [current_design]]"
puts " Total pieces: [sizeof_collection [get_cells *]]"
puts " Serving ports: [sizeof_collection [get_ports *]]"
puts "========================================"

# ====================== SECTION 4: TASTE TEST (LINKING) ======================
link
if {[link] != 1} {
    puts "Error: Ingredients don't mix! 🚫"
    exit 1
}

check_design > "${REPORT_DIR}/check_design.rpt"
check_design -summary >> "${REPORT_DIR}/check_design.rpt"

# ====================== SECTION 5: ADD SEASONING (CONSTRAINTS) ======================
if {[file exists $SDC_FILE]} {
    source $SDC_FILE
    puts "Perfect seasoning added! 🧂"
} else {
    puts "Error: Missing secret sauce at $SDC_FILE 😰"
    exit
}

# ====================== SECTION 6: PREPARE SCAN BUFFET ======================
puts "========================================"
puts "SETTING UP SCAN BUFFET TABLE 🍱"
puts "========================================"

set_scan_configuration \
    -chain_count 4 \
    -max_length 10 \
    -clock_mixing no_mix \
    -insert_terminal_lockup true \
    -voltage_mixing true \
    -power_domain_mixing true \
    -style multiplexed_flip_flop

puts "Cooking with scan mode... 🔥"
compile -scan > "${REPORT_DIR}/dft_compile.rpt"

# ====================== SECTION 7: LABEL DISHES (DFT SIGNALS) ======================
puts "========================================"
puts "LABELING BUFFET DISHES 🏷️"
puts "========================================"

# Main course labels
set_dft_signal -port [get_ports scan_clk]  -type ScanClock   -view existing_dft -timing {3 6}
set_dft_signal -port [get_ports scan_rst]  -type Reset       -view existing_dft -active_state 0
set_dft_signal -port [get_ports test_mode] -type Constant    -view existing_dft -active_state 1 
set_dft_signal -port [get_ports test_mode] -type TestMode    -view spec         -active_state 1 
set_dft_signal -port [get_ports SE]        -type ScanEnable  -view spec         -active_state 1 -usage scan
set_dft_signal -port [get_ports SI]        -type ScanDataIn  -view spec 
set_dft_signal -port [get_ports SO]        -type ScanDataOut -view spec  

# ====================== SECTION 8: CREATE MENU (TEST PROTOCOL) ======================
puts "========================================"
puts "CREATING TASTING MENU 📋"
puts "========================================"
create_test_protocol
write_test_protocol -output "${PATTERN_DIR}/scan.tp"

# ====================== SECTION 9: QUALITY CHECK ======================
puts "========================================"
puts "TASTE TEST BEFORE SERVING 👨‍🍳"
puts "========================================"
dft_drc -verbose > "${REPORT_DIR}/dft_drc_pre.rpt"
preview_dft -verbose > "${REPORT_DIR}/dft_preview.rpt"

# ====================== SECTION 10: ASSEMBLE DISH ======================
puts "========================================"
puts "ASSEMBLING FINAL DISH 🍛"
puts "========================================"
insert_dft
compile -scan -incremental > "${REPORT_DIR}/dft_scan_compile.rpt"

# ====================== SECTION 11: FINAL TASTE TEST ======================
puts "========================================"
puts "FINAL QUALITY CHECK ✅"
puts "========================================"
dft_drc -verbose -coverage_estimate > "${REPORT_DIR}/dft_drc_post.rpt"

# ====================== SECTION 12: PREPARE RECIPE CARDS ======================
report_scan_configuration > "${REPORT_DIR}/scan_configuration.rpt"
report_scan_chain > "${REPORT_DIR}/scan_chain_report.rpt"
report_scan_path -view existing_dft -chain all > "${REPORT_DIR}/scan_path_all.rpt"
report_scan_path -view existing_dft -cell all > "${REPORT_DIR}/scan_path_cell.rpt"
report_dft_configuration > "${REPORT_DIR}/dft_configuration.rpt"
report_dft_signal -view existing_dft > "${REPORT_DIR}/dft_signals.rpt"

# ====================== SECTION 13: PACKAGE FOR DELIVERY ======================
write_file -format verilog -hierarchy -output "${NETLIST_DIR}/${TOP_DESIGN}_scan.v"
write_file -format ddc -hierarchy -output "${NETLIST_DIR}/${TOP_DESIGN}_scan.ddc"
write_scan_def -output "${NETLIST_DIR}/${TOP_DESIGN}_scan.def"
write_sdf  "${NETLIST_DIR}/${TOP_DESIGN}_scan.sdf"
write_sdc  -nosplit  "${NETLIST_DIR}/${TOP_DESIGN}_scan.sdc"

# ====================== SECTION 14: RESTAURANT REVIEWS ======================
check_design > "${REPORT_DIR}/final_check_design.rpt"
report_timing -max_paths 10 > "${REPORT_DIR}/timing_with_scan.rpt"
report_area > "${REPORT_DIR}/area_with_scan.rpt"
report_power > "${REPORT_DIR}/power_with_scan.rpt"

# Michelin star timing checks ⭐
report_timing -delay max -max_paths 100 -significant_digits 4 -path_type full_clock_expanded > "${REPORT_DIR}/setup_timing.rpt"
report_timing -delay min -max_paths 100 -significant_digits 4 -path_type full_clock_expanded > "${REPORT_DIR}/hold_timing.rpt"
report_timing -delay max -slack_lesser_than 0 -max_paths 100 -significant_digits 4 > "${REPORT_DIR}/violated_setup.rpt"
report_timing -delay min -slack_lesser_than 0 -max_paths 100 -significant_digits 4 > "${REPORT_DIR}/violated_hold.rpt"

# Special dietary paths
set reg_cells [get_cells -hierarchical -filter "is_sequential==true"]
set reg_data_pins [get_pins -of_objects $reg_cells -filter "direction==in && (name==D || name==SI)"]
set reg_output_pins [get_pins -of_objects $reg_cells -filter "direction==out && name==Q"]
report_timing -delay max -from [all_inputs] -to $reg_data_pins -max_paths 5 > "${REPORT_DIR}/input2reg.rpt"
report_timing -delay max -from $reg_output_pins -to [all_outputs] -max_paths 5 > "${REPORT_DIR}/reg2output.rpt"
report_timing -delay max -from $reg_output_pins -to $reg_data_pins -max_paths 5 > "${REPORT_DIR}/reg2reg.rpt"

# Health inspection reports
report_constraint -all_violators -verbose > "${REPORT_DIR}/constraint_violators.rpt"
report_constraint -all -verbose > "${REPORT_DIR}/all_constraints.rpt"
report_clock_gating > "${REPORT_DIR}/clock_gating.rpt"
report_clock_timing -type latency > "${REPORT_DIR}/clock_latency.rpt"
report_path_group > "${REPORT_DIR}/path_groups.rpt"
report_design > "${REPORT_DIR}/design_stats.rpt"
report_hierarchy > "${REPORT_DIR}/hierarchy.rpt"
report_reference -hierarchy > "${REPORT_DIR}/cell_references.rpt"
check_design > "${REPORT_DIR}/design_checks.rpt"
check_timing > "${REPORT_DIR}/timing_checks.rpt"

# ====================== SECTION 15: CLEAN KITCHEN ======================
set_svf -off

# ====================== SECTION 16: BILL PRESENTATION ======================
puts "========================================"
puts "DINNER IS SERVED! 🎉"
puts "========================================"
puts "Today's Specials:"
puts " 1. Main Course: ${NETLIST_DIR}/${TOP_DESIGN}_scan.v"
puts " 2. Appetizer: ${PATTERN_DIR}/scan.tp"
puts " 3. Dessert: ${PATTERN_DIR}/scan_patterns.stil"
puts " 4. Recipe Book: $REPORT_DIR"
puts "========================================"
puts "Kitchen Stats:"
puts " Total ingredients: [sizeof_collection [get_cells *]]"
puts " Scannable dishes: [sizeof_collection [get_cells -filter \"is_scan==true\"]]"
puts " Serving lines: [sizeof_collection [get_scan_chains]]"
puts "========================================"

puts "Bon Appétit! DFT meal completed successfully! 🍽️🎯"
