# ============================================================
#                 NDM LIBRARY CREATION SCRIPT
# ============================================================
# File: NDM_Create.tcl
# Description: Creates NDM libraries from SAED 90nm files
#              in ICC2 Library Manager (icc2_lm_shell)
# ============================================================
# Run:
#   icc2_lm_shell -f NDM_create.tcl -output_log_file run.log
# ------------------------------------------------------------

# ------------------------------------------------------------
# 1. VARIABLE DEFINITIONS
# ------------------------------------------------------------
set worst_case_lib   "saed90nm_max.db"
set lib_name         "saed90nm_ndm"
set common_path      "/home/ICer/Downloads/Lib"
set std_cell_path    "synopsys/models"
set tech_file_path   "process/astro/tech/astroTechFile.tf"

# ------------------------------------------------------------
# 2. GLOBAL OPTIONS
# ------------------------------------------------------------
puts "INFO: Setting Library Manager options..."

set_app_options -name lib.workspace.allow_missing_related_pg_pins -value true
set_app_options -name lib.workspace.remove_frame_bus_properties -value true
set_app_options -name lib.workspace.save_design_views -value true
set_app_options -name file.lef.allow_empty_pin -value true
set_app_options -name lib.workspace.keep_all_physical_cells -value true
set_app_options -name lib.workspace.save_layout_views -value true
set_app_options -name design.enable_lib_cell_editing -value mutable

# ------------------------------------------------------------
# 3. CREATE WORKSPACE
# ------------------------------------------------------------
puts "INFO: Creating workspace '$lib_name'..."

create_workspace -flow exploration \
  -technology ${common_path}/${tech_file_path} \
  $lib_name

# ------------------------------------------------------------
# 4. SELECT WORKSPACE
# ------------------------------------------------------------
change_selection [get_workspaces $lib_name]

# ------------------------------------------------------------
# 5. LOAD TIMING LIBRARIES
# ------------------------------------------------------------
puts "INFO: Loading timing library..."
read_db ${common_path}/${std_cell_path}/${worst_case_lib}

# ------------------------------------------------------------
# 6. LOAD PHYSICAL LEF
# ------------------------------------------------------------
puts "INFO: Loading LEF..."
read_lef ${common_path}/lef/saed90nmEditted.lef

# ------------------------------------------------------------
# 7. SITE DEFINITIONS
# ------------------------------------------------------------
puts "INFO: Configuring site definitions..."

set site_list [get_site_defs unit]
if {[llength $site_list] > 0} {
    set_attribute $site_list symmetry Y
    set_attribute $site_list is_default true
} else {
    puts "WARNING: Site 'unit' not found."
}

# ------------------------------------------------------------
# 8. ROUTING DIRECTIONS
# ------------------------------------------------------------
puts "INFO: Setting routing directions..."

foreach layer {M2 M4 M6} {
    set_attribute [get_layers $layer] routing_direction vertical
}

foreach layer {M1 M3 M5} {
    set_attribute [get_layers $layer] routing_direction horizontal
}

# ------------------------------------------------------------
# 9. GROUP LIBRARIES
# ------------------------------------------------------------
group_libs

# ------------------------------------------------------------
# 10. VALIDATE
# ------------------------------------------------------------
check_workspace -details {all arcs_progress breakpoint_comparisons}

# ------------------------------------------------------------
# 11. PROCESS TO NDM
# ------------------------------------------------------------
process_workspaces -force -version O-2018.06

puts "INFO: NDM creation complete."

