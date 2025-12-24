############################################################
# ICC2 POWERPLANE SCRIPT
# Design   : spi_slave_spR
# Stage    : Power Planning
# Tool     : Synopsys ICC2
############################################################

############ To run it icc2_shell -f powerplan_icc2.tcl > powerplan.log 2>&1

#  Reports & Save
sh mkdir -p reports
sh mkdir -p outputs

set DESIGN spi_slave_spR
set SETUP_PATH /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/PNR/Setup
# Remove stale lock file
sh rm -f $SETUP_PATH/${DESIGN}.dlib/FP_DONE/design.ndm.lock

# Open previous floorplan block
open_block $SETUP_PATH/${DESIGN}.dlib:FP_DONE.design
copy_block -from_block ${DESIGN}.dlib:FP_DONE.design -to_block ${DESIGN}_pp
current_block ${DESIGN}_pp.design

start_gui

############################################################
# 1. Clear ignored layers if any
############################################################
report_ignored_layers
remove_ignored_layers -all -max_routing_layer -min_routing_layer
report_ignored_layers

############################################################
# 2. Create PG Nets
############################################################

# Create power/ground ports (these will be used in power plan)
create_port -port_type power -direction in VDD
create_port -port_type ground -direction in VSS

# Create power/ground nets
create_net -power VDD
create_net -ground VSS

# Connect ports to nets
connect_pg_net -net VDD [get_ports VDD]
connect_pg_net -net VSS [get_ports VSS]

# Connect all cell power pins to power nets
puts "INFO: Connecting all cell power pins..."
connect_pg_net -net VDD [get_pins -hierarchical */VDD]
connect_pg_net -net VSS [get_pins -hierarchical */VSS]

#########



set_app_option -name plan.pgroute.auto_connect_pg_net -value true

############################################################
# 3. PG Rings
############################################################
set ring_offset 2 ;  set ring_width 8 ; set ring_spacing 8

create_pg_region power_ring_region -core -expand_by_edge \
    "{{side: 1} {offset: $ring_offset}} \
     {{side: 2} {offset: $ring_offset}} \
     {{side: 3} {offset: $ring_offset}} \
     {{side: 4} {offset: $ring_offset}}"

set hm_top M8 ;  set vm_top M9
create_pg_ring_pattern ring_pattern \
    -horizontal_layer $hm_top -vertical_layer $vm_top \
    -horizontal_width $ring_width -vertical_width $ring_width \
    -horizontal_spacing $ring_spacing -vertical_spacing $ring_spacing

set_pg_strategy core_ring -pg_regions {power_ring_region} -pattern {{ name: ring_pattern } { nets: "VSS VDD" }}
compile_pg -strategies core_ring

check_pg_drc > reports/pg_ring_drc.rpt
check_pg_connectivity > reports/pg_ring_connectivity.rpt
check_pg_missing_vias > reports/pg_ring_missing_vias.rpt

############################################################
# 4. PG Mesh / Straps
############################################################
create_pg_mesh_pattern straps_vddvss -layers \
    {{{vertical_layer: M9} {width: 5} {pitch: 30} {spacing: interleaving} {offset:1} {trim:true}} \
     {{horizontal_layer: M8} {width: 5} {pitch: 30} {spacing: interleaving} {offset:6} {trim:true}}}

set_pg_strategy mesh_vddvss -core -pattern {{pattern: straps_vddvss} {nets: VDD VSS}} -extension {{stop: outermost_ring}}
compile_pg -strategies mesh_vddvss

# Optional second mesh
create_pg_mesh_pattern straps_vddvss2 -layers \
    {{{vertical_layer: M7} {width: 3} {pitch: 30} {spacing: interleaving} {offset:1} {trim:true}} \
     {{horizontal_layer: M6} {width: 3} {pitch: 30} {spacing: interleaving} {offset:6} {trim:true}}}

set_pg_strategy mesh_vddvss2 -core -pattern {{pattern: straps_vddvss2} {nets: VDD VSS}} -extension {{stop: outermost_ring}}
compile_pg -strategies mesh_vddvss2

check_pg_drc > reports/pg_mesh_drc.rpt
check_pg_connectivity > reports/pg_mesh_connectivity.rpt
check_pg_missing_vias > reports/pg_mesh_missing_vias.rpt

############################################################
# 5. PG Rails for Std Cells
############################################################

# First check available M1 tracks
report_track -layer M1
create_pg_std_cell_conn_pattern fixed_rails \
    -layers M1 \
    -rail_width 0.24 \
    -rail_shift 0.14 \
    -mark_as_follow_pin true \
    -check_std_cell_drc true

set_pg_strategy rails_M1 -core -pattern {{name: std_cell_rail} {nets: "VDD VSS"}}
compile_pg -strategies rails_M1

check_pg_drc > reports/pg_rails_drc.rpt
check_pg_connectivity > reports/pg_rails_connectivity.rpt
check_pg_missing_vias > reports/pg_rails_missing_vias.rpt

############################################################


analyze_power_plan -report_track_utilization_only > reports/track_utilization.rpt
report_utilization > reports/utilization.rpt
report_qor > reports/qor.rpt
report_timing > reports/timing.rpt

write_def       outputs/${DESIGN}.def
write_verilog   -include {all} outputs/${DESIGN}.v
write_sdc       -output outputs/${DESIGN}.sdc
save_block -as PP_DONE

#stop_gui
