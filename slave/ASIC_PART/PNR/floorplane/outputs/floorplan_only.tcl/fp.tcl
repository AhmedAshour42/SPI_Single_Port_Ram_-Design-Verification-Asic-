################################################################################
#
# Created by icc2 write_floorplan on Sat Dec 20 22:19:27 2025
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
    20.0000} {86.8800 86.2400} } -flip_first_row true -flip_alternate_row true \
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

set track [create_track -layer M1 -count 332 -dir Y -space 0.3200 -coord 0.1400 \
    -bbox {{0.0000 0.1400 } {106.8800 106.0600 }}]
set track [create_track -layer M1 -count 334 -dir X -space 0.3200 -coord 0.1400 \
    -bbox {{0.1400 0.0000 } {106.7000 106.2400 }}]
set track [create_track -layer M2 -count 332 -dir Y -space 0.3200 -coord 0.1400 \
    -bbox {{0.0000 0.1400 } {106.8800 106.0600 }}]
set track [create_track -layer M2 -count 334 -dir X -space 0.3200 -coord 0.1400 \
    -bbox {{0.1400 0.0000 } {106.7000 106.2400 }}]
set track [create_track -layer M3 -count 166 -dir Y -space 0.6400 -coord 0.1600 \
    -bbox {{0.0000 0.1600 } {106.8800 105.7600 }}]
set track [create_track -layer M3 -count 167 -dir X -space 0.6400 -coord 0.1600 \
    -bbox {{0.1600 0.0000 } {106.4000 106.2400 }}]
set track [create_track -layer M4 -count 166 -dir Y -space 0.6400 -coord 0.1600 \
    -bbox {{0.0000 0.1600 } {106.8800 105.7600 }}]
set track [create_track -layer M4 -count 167 -dir X -space 0.6400 -coord 0.1600 \
    -bbox {{0.1600 0.0000 } {106.4000 106.2400 }}]
set track [create_track -layer M5 -count 83 -dir Y -space 1.2800 -coord 0.8000 \
    -bbox {{0.0000 0.8000 } {106.8800 105.7600 }}]
set track [create_track -layer M5 -count 83 -dir X -space 1.2800 -coord 0.8000 \
    -bbox {{0.8000 0.0000 } {105.7600 106.2400 }}]
set track [create_track -layer M6 -count 83 -dir Y -space 1.2800 -coord 0.8000 \
    -bbox {{0.0000 0.8000 } {106.8800 105.7600 }}]
set track [create_track -layer M6 -count 83 -dir X -space 1.2800 -coord 0.8000 \
    -bbox {{0.8000 0.0000 } {105.7600 106.2400 }}]
set track [create_track -layer M7 -count 41 -dir Y -space 2.5600 -coord 2.0800 \
    -bbox {{0.0000 2.0800 } {106.8800 104.4800 }}]
set track [create_track -layer M7 -count 41 -dir X -space 2.5600 -coord 2.0800 \
    -bbox {{2.0800 0.0000 } {104.4800 106.2400 }}]
set track [create_track -layer M8 -count 28 -dir Y -space 3.8400 -coord 0.8000 \
    -bbox {{0.0000 0.8000 } {106.8800 104.4800 }}]
set track [create_track -layer M8 -count 28 -dir X -space 3.8400 -coord 0.8000 \
    -bbox {{0.8000 0.0000 } {104.4800 106.2400 }}]
set track [create_track -layer M9 -count 20 -dir Y -space 5.1200 -coord 4.6400 \
    -bbox {{0.0000 4.6400 } {106.8800 101.9200 }}]
set track [create_track -layer M9 -count 20 -dir X -space 5.1200 -coord 4.6400 \
    -bbox {{4.6400 0.0000 } {101.9200 106.2400 }}]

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


