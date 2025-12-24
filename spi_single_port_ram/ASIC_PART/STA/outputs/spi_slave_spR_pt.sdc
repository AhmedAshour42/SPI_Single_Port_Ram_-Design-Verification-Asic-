###############################################################################
#
# Created by PrimeTime write_sdc on Tue Dec 23 05:30:48 2025
#
###############################################################################

set sdc_version 2.1

set_units -time ns -capacitance fF -current uA -voltage V -resistance 1MOhm
###############################################################################
#  
# Units
# capacitive_load_unit           : 0.001 pF
# current_unit                   : 1e-06 A
# resistance_unit                : 1000 kOhm
# time_unit                      : 1 ns
# voltage_unit                   : 1 V
###############################################################################
set_operating_conditions -analysis_type on_chip_variation  -library [get_libs \
 {saed90nm_typ.db:saed90nm_typ}] 
###############################################################################
# Clock Related Information
###############################################################################
create_clock -name clk -period 20 -waveform { 0 10 } [get_ports {clk}]
set_clock_latency -source -max  1 [get_clocks {clk}]
set_clock_latency -source -min  1 [get_clocks {clk}]
set_clock_uncertainty  0.15 [get_clocks {clk}]
set_clock_transition -rise -max  0.1 [get_clocks {clk}]
set_clock_transition -fall -max  0.1 [get_clocks {clk}]
set_clock_transition -rise -min  0.1 [get_clocks {clk}]
set_clock_transition -fall -min  0.1 [get_clocks {clk}]
###############################################################################
# Point to Point exceptions
###############################################################################
set_false_path -from [get_ports {rst_n}] 
###############################################################################
# External Delay Information
###############################################################################
set_input_delay  3 -clock [get_clocks {clk}] -max [get_ports {MOSI}]
set_input_delay  0.5 -clock [get_clocks {clk}] -min [get_ports {MOSI}]
set_input_delay  3 -clock [get_clocks {clk}] -max [get_ports {SS_n}]
set_input_delay  0.5 -clock [get_clocks {clk}] -min [get_ports {SS_n}]
set_output_delay  3 -clock [get_clocks {clk}] -max [get_ports {MISO}]
set_output_delay  0.5 -clock [get_clocks {clk}] -min [get_ports {MISO}]
set_load -pin_load  1 [get_ports {MISO}]
set_wire_load_mode enclosed
set_max_capacitance  10 [current_design]
set_max_fanout  16 [current_design]
set_max_transition  0.5 [current_design]
set_max_capacitance  48 [get_ports {SS_n}]
set_min_capacitance  1 [get_ports {SS_n}]
set_max_transition  0.156837 [get_ports {SS_n}]
set_max_capacitance  48 [get_ports {MOSI}]
set_min_capacitance  1 [get_ports {MOSI}]
set_max_transition  0.156837 [get_ports {MOSI}]
set_max_capacitance  96 [get_ports {clk}]
set_min_capacitance  1 [get_ports {clk}]
set_max_transition  0.232902 [get_ports {clk}]
set_driving_cell -rise -min -lib_cell NBUFFX2 [get_ports {SS_n}]
set_driving_cell -fall -min -lib_cell NBUFFX2 [get_ports {SS_n}]
set_driving_cell -rise -max -lib_cell NBUFFX2 [get_ports {SS_n}]
set_driving_cell -fall -max -lib_cell NBUFFX2 [get_ports {SS_n}]
set_driving_cell -rise -min -lib_cell NBUFFX2 [get_ports {MOSI}]
set_driving_cell -fall -min -lib_cell NBUFFX2 [get_ports {MOSI}]
set_driving_cell -rise -max -lib_cell NBUFFX2 [get_ports {MOSI}]
set_driving_cell -fall -max -lib_cell NBUFFX2 [get_ports {MOSI}]
set_driving_cell -rise -min -lib_cell NBUFFX4 [get_ports {clk}]
set_driving_cell -fall -min -lib_cell NBUFFX4 [get_ports {clk}]
set_driving_cell -rise -max -lib_cell NBUFFX4 [get_ports {clk}]
set_driving_cell -fall -max -lib_cell NBUFFX4 [get_ports {clk}]
###############################################################################
# POCV Information
###############################################################################
