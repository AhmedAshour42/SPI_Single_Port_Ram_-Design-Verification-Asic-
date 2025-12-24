################################################################################
#
# Created by icc2 write_floorplan on Wed Dec 17 04:24:00 2025
#
################################################################################


set _dirName__0 [file dirname [file normalize [info script]]]

################################################################################
# Rows
################################################################################

remove_site_arrays -all

remove_site_rows -all

################################################################################
# Pins
################################################################################

set __pins [get_terminals -quiet]
if {[sizeof_collection $__pins] > 0} {
set __termShapes [get_shapes -of_objects [get_terminals * -quiet] -quiet]
if {[sizeof_collection $__termShapes] > 0} {
remove_shapes $__termShapes
}
set __termVias [get_vias -of_objects [get_terminals * -quiet] -quiet]
if {[sizeof_collection $__termVias] > 0} {
remove_vias $__termVias
}
}

################################################################################
# Net shapes and vias
################################################################################

set __netshapes [get_shapes -quiet]
if {[sizeof_collection $__netshapes] > 0} {
remove_shapes $__netshapes
}

set __vias [get_vias -quiet]
if {[sizeof_collection $__vias] > 0} {
remove_vias $__vias
}

################################################################################
# Read DEF
################################################################################

read_def  ${_dirName__0}/floorplan.def

################################################################################
# Voltage areas
################################################################################

remove_voltage_areas -all



################################################################################
# User attributes of voltage areas
################################################################################

################################################################################
# Site arrays
################################################################################

create_site_array -name unit_row -site unit -default -boundary { {20.0000 \
    20.0000} {81.1200 80.4800} } -flip_first_row false -flip_alternate_row true \
    -transparent false -direction horizontal -x_margin 0.0000 -y_margin 0.0000 \
    -core_offset { 20.0000 20.0000 } -aligned true

################################################################################
# User attributes of site arrays
################################################################################


################################################################################
# User attributes of site rows
################################################################################


################################################################################
# Keepouts
################################################################################


################################################################################
# User attributes of cells
################################################################################


################################################################################
# Bounds and user attributes of bound shapes
################################################################################

remove_bounds -all


################################################################################
# User attributes of bounds
################################################################################


################################################################################
# Pin guides
################################################################################

remove_pin_guides -all


################################################################################
# Route guides and their user attributes
################################################################################

remove_routing_guides -all



################################################################################
# Blockages
################################################################################

remove_placement_blockages -all

create_placement_blockage -name BLK_HARD1 -type hard -boundary { {70.0000 \
    70.0000} {150.0000 150.0000} }
create_placement_blockage -type partial -blocked_percentage 40 -boundary { \
    {150.0000 150.0000} {200.0000 200.0000} }
create_placement_blockage -type soft -boundary { {200.0000 200.0000} {250.0000 \
    250.0000} }


remove_routing_blockages -all

remove_pin_blockages -all

remove_shaping_blockages -all

################################################################################
# User attributes of blockages
################################################################################



################################################################################
# Module Boundaries
################################################################################

set hbCells [get_cells -quiet -filter hierarchy_type==boundary -hierarchical]
if [sizeof_collection $hbCells] {
   set_cell_hierarchy_type -type normal $hbCells
}


################################################################################
# I/O guides
################################################################################

remove_io_guides -all


################################################################################
# User attributes of I/O guides
################################################################################


################################################################################
# Edit groups
################################################################################

remove_edit_groups -all


################################################################################
# User attributes of edit groups
################################################################################


################################################################################
# PG regions
################################################################################

remove_pg_regions -all


################################################################################
# User attributes of pg regions
################################################################################


################################################################################
# Routing corridors
################################################################################

remove_routing_corridors -all


################################################################################
# Routing directions
################################################################################

set_attribute -objects [get_layers M1] -name routing_direction -value vertical
set_attribute -objects [get_layers M2] -name routing_direction -value horizontal
set_attribute -objects [get_layers M3] -name routing_direction -value vertical
set_attribute -objects [get_layers M4] -name routing_direction -value horizontal
set_attribute -objects [get_layers M5] -name routing_direction -value vertical
set_attribute -objects [get_layers M6] -name routing_direction -value horizontal
set_attribute -objects [get_layers M7] -name routing_direction -value vertical
set_attribute -objects [get_layers M8] -name routing_direction -value horizontal
set_attribute -objects [get_layers M9] -name routing_direction -value vertical

################################################################################
# Tracks and their user attributes
################################################################################

remove_tracks -all

set track [create_track -layer M1 -count 314 -dir Y -space 0.3200 -coord 0.1900 \
    -bbox {{0.0000 0.1900 } {101.1200 100.3500 }}]
set track [create_track -layer M1 -count 316 -dir X -space 0.3200 -coord 0.1900 \
    -bbox {{0.1900 0.0000 } {100.9900 100.4800 }}]
set track [create_track -layer M2 -count 314 -dir Y -space 0.3200 -coord 0.2000 \
    -bbox {{0.0000 0.2000 } {101.1200 100.3600 }}]
set track [create_track -layer M2 -count 316 -dir X -space 0.3200 -coord 0.2000 \
    -bbox {{0.2000 0.0000 } {101.0000 100.4800 }}]
set track [create_track -layer M3 -count 157 -dir Y -space 0.6400 -coord 0.1600 \
    -bbox {{0.0000 0.1600 } {101.1200 100.0000 }}]
set track [create_track -layer M3 -count 158 -dir X -space 0.6400 -coord 0.1600 \
    -bbox {{0.1600 0.0000 } {100.6400 100.4800 }}]
set track [create_track -layer M4 -count 157 -dir Y -space 0.6400 -coord 0.1600 \
    -bbox {{0.0000 0.1600 } {101.1200 100.0000 }}]
set track [create_track -layer M4 -count 158 -dir X -space 0.6400 -coord 0.1600 \
    -bbox {{0.1600 0.0000 } {100.6400 100.4800 }}]
set track [create_track -layer M5 -count 78 -dir Y -space 1.2800 -coord 0.8000 \
    -bbox {{0.0000 0.8000 } {101.1200 99.3600 }}]
set track [create_track -layer M5 -count 79 -dir X -space 1.2800 -coord 0.8000 \
    -bbox {{0.8000 0.0000 } {100.6400 100.4800 }}]
set track [create_track -layer M6 -count 78 -dir Y -space 1.2800 -coord 0.8000 \
    -bbox {{0.0000 0.8000 } {101.1200 99.3600 }}]
set track [create_track -layer M6 -count 79 -dir X -space 1.2800 -coord 0.8000 \
    -bbox {{0.8000 0.0000 } {100.6400 100.4800 }}]
set track [create_track -layer M7 -count 39 -dir Y -space 2.5600 -coord 2.0800 \
    -bbox {{0.0000 2.0800 } {101.1200 99.3600 }}]
set track [create_track -layer M7 -count 39 -dir X -space 2.5600 -coord 2.0800 \
    -bbox {{2.0800 0.0000 } {99.3600 100.4800 }}]
set track [create_track -layer M8 -count 26 -dir Y -space 3.8400 -coord 0.8000 \
    -bbox {{0.0000 0.8000 } {101.1200 96.8000 }}]
set track [create_track -layer M8 -count 27 -dir X -space 3.8400 -coord 0.8000 \
    -bbox {{0.8000 0.0000 } {100.6400 100.4800 }}]
set track [create_track -layer M9 -count 19 -dir Y -space 5.1200 -coord 4.6400 \
    -bbox {{0.0000 4.6400 } {101.1200 96.8000 }}]
set track [create_track -layer M9 -count 19 -dir X -space 5.1200 -coord 4.6400 \
    -bbox {{4.6400 0.0000 } {96.8000 100.4800 }}]

################################################################################
# Terminals/shapes/vias of ports with user attributes
################################################################################

################################################################################
# User attributes of ports
################################################################################


################################################################################
# Shapes and vias of net and their user attributes
################################################################################


################################################################################
# User attributes of routing rules
################################################################################


################################################################################
# User attributes of pins
################################################################################


################################################################################
# User attributes of nets
################################################################################


################################################################################
# User attributes of current block
################################################################################


