# ============================================================
#                     NDM LIBRARY CREATION SCRIPT
# ============================================================
# File: NDM_Create.tcl
# Description: Creates NDM libraries from SAED 90nm files
#              in ICC2 Library Manager. Saves all outputs in
#              a dedicated output folder.
# ============================================================
####### to run script #######
#     icc2_lm_shell -f NDM_create.tcl -output_log_file run.log 
# ------------------------------------------------------------
# 0. OUTPUT DIRECTORY
# ------------------------------------------------------------

# ------------------------------------------------------------
# 1. VARIABLE DEFINITIONS
# ------------------------------------------------------------
set worst_case_lib   "saed90nm_max.db"           ;# Worst-case timing library
set lib_name         "saed90nm_ndm"              ;# NDM library name
set common_path      "/home/ICer/Downloads/Lib"  ;# Base directory
set std_cell_path    "/synopsys/models"          ;# Standard cell library path
set tech_file_path   "/process/astro/tech/astroTechFile.tf" ;# Technology file

# ------------------------------------------------------------
# 2. SET GLOBAL APPLICATION OPTIONS
# ------------------------------------------------------------
puts "INFO: Setting global Library Manager options..."
# Allow missing related power/ground pins
set_app_options -name lib.workspace.allow_missing_related_pg_pins -value true
# Remove bus properties from frame views
set_app_options -name lib.workspace.remove_frame_bus_properties -value true
# Save design views
set_app_options -name lib.workspace.save_design_views -value true
# Allow empty pins in LEF
set_app_options -name file.lef.allow_empty_pin -value true
# Keep all physical cells
set_app_options -name lib.workspace.keep_all_physical_cells -value true
# Save layout views
set_app_options -name lib.workspace.save_layout_views -value true
# Allow editing library cells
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
# Required to set workspace-specific options and read libraries
change_selection [get_workspaces $lib_name]

# ------------------------------------------------------------
# 5. LOAD TIMING LIBRARY
# ------------------------------------------------------------
puts "INFO: Loading worst-case timing library..."
read_db ${common_path}/${std_cell_path}/${worst_case_lib}

# ------------------------------------------------------------
# 6. LOAD PHYSICAL/ABSTRACT VIEWS (LEF)
# ------------------------------------------------------------
puts "INFO: Loading physical views from LEF..."
read_lef ${common_path}/lef/saed90nmEditted.lef

# ------------------------------------------------------------
# 7. CONFIGURE SITE DEFINITIONS
# ------------------------------------------------------------
puts "INFO: Configuring site definitions..."
set site_list [get_site_defs unit]
if {[llength $site_list] > 0} {
    set_attribute $site_list symmetry Y
    set_attribute $site_list is_default true
    puts "INFO: Site 'unit' configured successfully."
} else {
    puts "WARNING: Site 'unit' not found. Continuing..."
}

# ------------------------------------------------------------
# 8. SET ROUTING DIRECTIONS
# ------------------------------------------------------------
puts "INFO: Setting routing layer directions..."
foreach layer [list M2 M4 M6] {
    set layer_obj [get_layers $layer]
    if {[llength $layer_obj] > 0} {
        set_attribute $layer_obj routing_direction vertical
        puts "INFO: Layer $layer set to vertical routing."
    }
}
foreach layer [list M1 M3 M5] {
    set layer_obj [get_layers $layer]
    if {[llength $layer_obj] > 0} {
        set_attribute $layer_obj routing_direction horizontal
        puts "INFO: Layer $layer set to horizontal routing."
    }
}

# ------------------------------------------------------------
# 9. ANALYZE AND GROUP LIBRARIES
# ------------------------------------------------------------
puts "INFO: Grouping libraries..."
group_libs

# ------------------------------------------------------------
# 10. VALIDATE WORKSPACE
# ------------------------------------------------------------
puts "INFO: Validating workspace..."
check_workspace -details {all arcs_progress breakpoint_comparisons}

# ------------------------------------------------------------
# 11. PROCESS WORKSPACES TO CREATE NDM (EXPLORATION FLOW)
# ------------------------------------------------------------
puts "INFO: Processing workspaces to NDM format..."
process_workspaces -force \
                   -version O-2018.06

# ----------------------------------------------------------
# ------------------------------------------------------------
# 13. CLEANUP
# ------------------------------------------------------------
puts "INFO: NDM creation process completed."
# Workspace automatically cleaned up after processing
# quit ;# Uncomment to exit ICC2 Library Manager automatically

