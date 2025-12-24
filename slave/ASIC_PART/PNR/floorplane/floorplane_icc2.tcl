############################################################
#  ICC2 FLOORPLAN SCRIPT
#  Design   : Slave
#  Stage    : Floorplan
#  Tool     : Synopsys ICC2
############################################################
## to run the script icc2_shell -f floorplan_icc2.tcl | tee floorplan.log

##############################
# 1. Design Setup
##############################
set DESIGN Slave
set SETUP_PATH /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/PNR/Setup

# Remove stale lock file
sh rm -f $SETUP_PATH/${DESIGN}.dlib/golden_wrapper_setup/design.ndm.lock

# Open and copy block
open_block $SETUP_PATH/${DESIGN}.dlib:golden_wrapper_setup.design
copy_block -from_block ${DESIGN}.dlib:golden_wrapper_setup.design \
           -to_block   ${DESIGN}_fp
current_block ${DESIGN}_fp.design

start_gui

############################################################
# 2. Routing Layers & Site Definition
############################################################

# Preferred routing directions
set_attribute [get_layers {M1 M3 M5 M7 M9}] routing_direction vertical
set_attribute [get_layers {M2 M4 M6 M8 AP}] routing_direction horizontal

# Track offsets (technology dependent)
set_attribute [get_layers M1] track_offset 0.03
set_attribute [get_layers M2] track_offset 0.04

# Maximum routing layer
set_ignored_layers -max_routing_layer M8

# Site definition
#🔧 Defines standard cell site behavior
#🧠 Controls row mirroring and placement legality
set_attribute [get_site_defs unit] is_default true
set_attribute [get_site_defs unit] symmetry Y

############################################################
# 3. Floorplan Initialization
############################################################
initialize_floorplan \
    -control_type core \
    -core_utilization 0.60 \
    -shape R \
    -orientation N \
    -core_offset {20 20 20 20} \
    -flip_first_row false \
    -side_ratio {1 1}

############################################################
# 4. Macro Handling (Safe for No-Macro Designs)
############################################################
set MACROS [get_cells -physical_context -filter "is_hard_macro==true" -quiet]

if {[sizeof_collection $MACROS] > 0} {
    create_keepout_margin \
        -type hard \
        -outer {2 2 2 2} \
        $MACROS
    puts "INFO: Macro keepout margins created."
} else {
    puts "INFO: No hard macros found  skipping macro keepouts."
}

############################################################
# 5. Pin Placement
############################################################

# Global pin constraints
set_block_pin_constraints \
    -allowed_layers {M3 M4 M5 M6} \
    -sides {1 2 3 4} \
    -corner_keepout_num_tracks 1

# Input pins
set_individual_pin_constraints \
    -length 1 \
    -allowed_layers {M4 M5 M6 M7 M8} \
    -ports [all_inputs]
place_pins -ports [all_inputs]

# Output pins (separate clocks)
set_individual_pin_constraints \
    -length 1 \
    -width 0.112 \
    -allowed_layers {M4 M5 M6 M7} \
    -ports [get_ports *clk]

set_individual_pin_constraints \
    -length 1 \
    -allowed_layers {M4 M5 M6 M7 M8} \
    -ports [remove_from_collection [all_outputs] [get_ports *clk]]

place_pins -ports [all_outputs]

# Place remaining pins & legalize
place_pins -self
place_pins -legalize -ports [all_inputs]
place_pins -legalize -ports [all_outputs]

check_pin_placement

############################################################
# 6. Placement Blockages
############################################################

# Example blockages (project specific)
create_placement_blockage -type hard    -boundary {{70 70} {150 150}} -name BLK_HARD1
create_placement_blockage -type partial -boundary {{150 150} {200 200}} -blocked_percentage 40
create_placement_blockage -type soft    -boundary {{200 200} {250 250}}

############################################################
# 7. Tap Cell Insertion
############################################################
create_tap_cells \
    -lib_cell saed90nm_max/DCAP \
    -pattern stagger \
    -distance 15 \
    -skip_fixed_cells

############################################################
# 8. Power Planning
############################################################

# Create PG ports & nets
create_port -port_type power  -direction in VDD
create_port -port_type ground -direction in VSS
create_net  -power  VDD
create_net  -ground VSS

# Connect PG
connect_pg_net -net VDD [get_ports VDD]
connect_pg_net -net VSS [get_ports VSS]
connect_pg_net -net VDD [get_pins -hierarchical */VDD]
connect_pg_net -net VSS [get_pins -hierarchical */VSS]

# M1 rails
create_pg_std_cell_conn_pattern M1_RAIL \
    -layers M1 -rail_width 0.15

set_pg_strategy PG_RAILS \
    -core \
    -pattern {{name: M1_RAIL} {nets: VDD VSS}}

compile_pg -strategies PG_RAILS

# Core mesh
create_pg_mesh_pattern CORE_MESH \
    -layers {
        {{vertical_layer: M4}   {pitch: 2.2} {width: 0.22}}
        {{horizontal_layer: M5} {pitch: 2.6} {width: 0.26}}
    }

set_pg_strategy PG_MESH \
    -core \
    -pattern {{name: CORE_MESH} {nets: VDD VSS}}

compile_pg -strategies PG_MESH

############################################################
# 9. PG Checks
############################################################
check_pg_drc
check_pg_missing_vias
check_pg_connectivity

############################################################
# 10. Reports
############################################################
sh mkdir -p reports
sh mkdir -p outputs
report_design -floorplan        > reports/design_floorplan.rpt
report_utilization              > reports/utilization.rpt
report_ports [all_inputs]       > reports/input_ports.rpt
report_ports [all_outputs]      > reports/output_ports.rpt
report_pg_strategy              > reports/pg_strategy.rpt
report_qor                      > reports/qor.rpt

############################################################
# 11. Save & Outputs
############################################################
save_block -as FP_DONE

write_def       outputs/${DESIGN}.def
write_floorplan -output outputs/floorplan.tcl

############################################################
#                END OF FLOORPLAN
############################################################

