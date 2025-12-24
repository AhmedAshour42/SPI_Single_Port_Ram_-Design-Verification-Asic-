# ============================================================
# ICC2 DESIGN SETUP SCRIPT
# ============================================================
# File: design_setup.tcl
# Description: Sets up the design library for the Slave ASIC 
#              in ICC2, including loading netlist, constraints, 
#              and parasitic information.
# ============================================================
#   to Run it Use icc2_shell -f setup.tcl -output_log_file setup.log 2>&1 | tee console_output.log

# ================================================
# ================== Path Definitions ============
# ================================================
# Define all file paths and directories at the beginning
set search_path "/home/ICer/Downloads/Lib"
set reference_library_path "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/PNR/NDM_CREATE/saed90nm_max.ndm"
set tech_file_path "${search_path}/process/astro/tech/astroTechFile.tf"
set verilog_netlist_path "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.v"
set sdc_constraints_path "/home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc"
set tech_kit_path "${search_path}/Technology_Kit/starrcxt"
set tech2itf_map_path "${tech_kit_path}/tech2itf.map"
set max_tluplus_path "${tech_kit_path}/tluplus/saed90nm_1p9m_1t_Cmax.tluplus"
set min_tluplus_path "${tech_kit_path}/tluplus/saed90nm_1p9m_1t_Cmin.tluplus"

# ================================================
# ================== Search Path =================
# ================================================
# Set the search path for library and tech files
set_app_var search_path $search_path

# ================================================
# ================== NDM Library =================
# ================================================
# Specify the reference NDM library for standard cells
set reference_library $reference_library_path

# ================================================
# =================== Techfile ===================
# ================================================
# Path to the technology file
set TECH_FILE $tech_file_path

# ================================================
# ================ Design Library ================
# ================================================
# Create the design library using the tech file and reference library
create_lib -technology $TECH_FILE -ref_libs $reference_library Slave.dlib

# ================================================
# ================== Load Design =================
# ================================================
# Read the Verilog netlist for the top module
read_verilog \
  -top golden_wrapper \
  $verilog_netlist_path
# Read the top-level design using outline view (efficient for large designs)
#read_verilog_outline -top leon3mp leon3mp_io_fc.v

# ----------- Read SDC -----------
# Load the timing constraints
read_sdc $sdc_constraints_path

# ================================================
# ===================== TLU+ =====================
# ================================================
# Path to the StarRCXT technology kit
set Tech $tech_kit_path

# Read parasitic tech files for max and min corners
read_parasitic_tech -layermap $tech2itf_map_path -tlup $max_tluplus_path -name maxTLU
read_parasitic_tech -layermap $tech2itf_map_path -tlup $min_tluplus_path -name minTLU

# Set parasitic parameters for timing analysis
set_parasitic_parameters -late_spec maxTLU -early_spec minTLU

# ================================================
# =================== End Step ===================
# ================================================
# Save the block as the setup design
save_block -as golden_wrapper_setup Slave.dlib:golden_wrapper.design
