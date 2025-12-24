# Define paths using variables for easy modification
set STD_CELLS_DIR "/home/ICer/Downloads/Lib/synopsys/models"
set RTL_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/STA_PART"
set REPORT_DIR "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/STA_PART/reports"
set SVF_FILE "${REPORT_DIR}/golden_wrapper.svf"
set netlist_file "${REPORT_DIR}/golden_wrapper_netlist.v"
set SDC_FILE      "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/STA_PART/SDC.tcl"
set TOP_DESIGN "golden_wrapper"

# ============================================================================
# SECTION 2: TECHNOLOGY LIBRARIES SETUP
# ============================================================================
# SAED90nm libraries (max_hvt for setup, min for hold, etc.)
set LIB_MAX_HVT "${STD_CELLS_DIR}/saed90nm_max_hvt.db"
set LIB_TYP "${STD_CELLS_DIR}/saed90nm_typ.db"
set LIB_MIN "${STD_CELLS_DIR}/saed90nm_min.db"
set LIB_MAX "${STD_CELLS_DIR}/saed90nm_max.db"

# Set target and link libraries (multi-corner)
set target_library [list $LIB_MAX_HVT $LIB_TYP $LIB_MIN $LIB_MAX]
set link_library [concat * $target_library]


# 4. Read design
read_verilog $netlist_file
current_design $TOP_DESIGN
link

# 5. Read constraints
read_sdc $SDC_FILE



gui_start
