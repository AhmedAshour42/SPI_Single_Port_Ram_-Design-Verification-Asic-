############################################################
# ICC2 FLOORPLAN SCRIPT - Floorplan only
# Design   : spi_single_port_ram
# Stage    : Floorplan
# Tool     : Synopsys ICC2
############################################################
# run:
# icc2_shell -f floorplan_icc2.tcl | tee floorplan.log

set DESIGN spi_slave_spR
set SETUP_PATH /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/PNR/Setup

# Remove stale lock file
sh rm -f $SETUP_PATH/${DESIGN}.dlib/spi_slave_spR_setup/design.ndm.lock

# Open and copy block
open_block $SETUP_PATH/${DESIGN}.dlib:spi_slave_spR_setup.design
copy_block -from_block ${DESIGN}.dlib:spi_slave_spR_setup.design \
           -to_block   ${DESIGN}_fp
current_block ${DESIGN}_fp.design

start_gui

############################################################
# 2. Routing Layers & Site Definition
############################################################
set_attribute [get_layers {M1 M3 M5 M7 M9}] routing_direction vertical
set_attribute [get_layers {M2 M4 M6 M8 AP}] routing_direction horizontal

set_attribute [get_layers M1] track_offset 0.30
set_attribute [get_layers M2] track_offset 0.30

set_ignored_layers -max_routing_layer M8

set_attribute [get_site_defs unit] is_default true
set_attribute [get_site_defs unit] symmetry Y

############################################################
# 3. Floorplan Initialization
############################################################
initialize_floorplan \
  -core_utilization .5 \
  -shape R \
  -orientation N \
  -core_offset {20} \
  -flip_first_row true \
  -side_ratio {1 1}

############################################################
# 4. Macro Handling
############################################################
set MACROS [get_cells -physical_context -filter "is_hard_macro==true" -quiet]

if {[sizeof_collection $MACROS] > 0} {
    create_keepout_margin -type hard -outer {2 2 2 2} $MACROS
    puts "INFO: Macro keepout margins created."
} else {
    puts "INFO: No hard macros found, skipping."
}

############################################################
# 5. Pin Placement
############################################################
set_block_pin_constraints \
  -allowed_layers {M3 M4 M5 M6} \
  -sides {1 2 3 4} \
  -corner_keepout_num_tracks 1

set_individual_pin_constraints \
  -length 1 \
  -allowed_layers {M4 M5 M6 M7 M8} \
  -ports [all_inputs]

place_pins -ports [all_inputs]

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

place_pins -self
place_pins -legalize -ports [all_inputs]
place_pins -legalize -ports [all_outputs]

check_pin_placement > check_pin_placement.rpt

############################################################
# 6. Placement Blockages (example only)
############################################################
create_placement_blockage -type hard    -boundary {{70 70} {150 150}} -name BLK_HARD1
create_placement_blockage -type partial -boundary {{150 150} {200 200}} -blocked_percentage 40
create_placement_blockage -type soft    -boundary {{200 200} {250 250}}

remove_placement_blockages -all

############################################################
# 7. Tap Cell Insertion
############################################################
create_tap_cells -lib_cell saed90nm_max/DCAP -pattern stagger         -distance 15
remove_cell tap*

create_tap_cells -lib_cell saed90nm_max/DCAP -pattern every_row       -distance 10
remove_cell tap*

create_tap_cells -lib_cell saed90nm_max/DCAP -pattern every_other_row -distance 10
remove_cell tap*

############################################################
# 8. Reports & Save
############################################################
sh mkdir -p reports
sh mkdir -p outputs

report_design -floorplan > reports/design_floorplan.rpt
report_utilization       > reports/utilization.rpt
report_ports [all_inputs]  > reports/input_ports.rpt
report_ports [all_outputs] > reports/output_ports.rpt
report_cell              > reports/cells.rpt
report_nets              > reports/nets.rpt
report_qor               > reports/qor.rpt
get_placement_blockages  > reports/Blockage.rpt

save_block -as FP_DONE

write_def outputs/${DESIGN}_floorplan.def
write_floorplan -output outputs/floorplan_only.tcl

