###############################################################################
#
# Created by PrimeTime write_sdc on Tue Dec 23 05:33:58 2025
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
create_clock -name scan_clk -period 20 -waveform { 0 10 } [get_ports {scan_clk}]
set_clock_latency -source -max  1 [get_clocks {scan_clk}]
set_clock_latency -source -min  1 [get_clocks {scan_clk}]
set_clock_uncertainty  0.15 [get_clocks {scan_clk}]
set_clock_transition -rise -max  0.1 [get_clocks {scan_clk}]
set_clock_transition -fall -max  0.1 [get_clocks {scan_clk}]
set_clock_transition -rise -min  0.1 [get_clocks {scan_clk}]
set_clock_transition -fall -min  0.1 [get_clocks {scan_clk}]
set_clock_groups -asynchronous -name clk_1 -group [get_clocks {clk}] -group \
 [get_clocks {scan_clk}]
###############################################################################
# Point to Point exceptions
###############################################################################
set_false_path -from [get_clocks {scan_clk}] -to [get_clocks {clk}]
set_false_path -from [get_clocks {clk}] -to [get_clocks {scan_clk}]
set_false_path -from [get_ports {rst_n}] 
set_false_path -from [get_ports {scan_rst}] 
set_false_path -from [get_ports {SE}] 
set_false_path -from [get_ports {test_mode}] 
###############################################################################
# External Delay Information
###############################################################################
set_input_delay  3 -clock [get_clocks {clk}] -max [get_ports {MOSI}]
set_input_delay  0.5 -clock [get_clocks {clk}] -min [get_ports {MOSI}]
set_input_delay  3 -clock [get_clocks {clk}] -max [get_ports {SS_n}]
set_input_delay  0.5 -clock [get_clocks {clk}] -min [get_ports {SS_n}]
set_input_delay  5 -clock [get_clocks {scan_clk}] -max [get_ports {SI}]
set_input_delay  1 -clock [get_clocks {scan_clk}] -min [get_ports {SI}]
set_input_delay  5 -clock [get_clocks {scan_clk}] -max [get_ports {SE}]
set_input_delay  1 -clock [get_clocks {scan_clk}] -min [get_ports {SE}]
set_input_delay  5 -clock [get_clocks {scan_clk}] -max [get_ports {test_mode}]
set_input_delay  1 -clock [get_clocks {scan_clk}] -min [get_ports {test_mode}]
set_input_delay  5 -clock [get_clocks {scan_clk}] -max [get_ports {scan_rst}]
set_input_delay  1 -clock [get_clocks {scan_clk}] -min [get_ports {scan_rst}]
set_output_delay  3 -clock [get_clocks {clk}] -max [get_ports {MISO}]
set_output_delay  0.5 -clock [get_clocks {clk}] -min [get_ports {MISO}]
set_output_delay  5 -clock [get_clocks {scan_clk}] -max [get_ports {SO}]
set_output_delay  1 -clock [get_clocks {scan_clk}] -min [get_ports {SO}]
set_case_analysis 0 [get_ports {test_mode}]
set_load -pin_load  1.5 [get_ports {SO}]
set_load -pin_load  1 [get_ports {MISO}]
set_wire_load_mode enclosed
set_max_capacitance  10 [current_design]
set_max_fanout  16 [current_design]
set_max_transition  0.5 [current_design]
set_max_capacitance  96 [get_ports {clk}]
set_min_capacitance  1 [get_ports {clk}]
set_max_fanout  8 [get_ports {clk}]
set_max_transition  0.232902 [get_ports {clk}]
set_max_capacitance  48 [get_ports {test_mode}]
set_min_capacitance  1 [get_ports {test_mode}]
set_max_transition  0.156837 [get_ports {test_mode}]
set_max_capacitance  48 [get_ports {MOSI}]
set_min_capacitance  1 [get_ports {MOSI}]
set_max_transition  0.156837 [get_ports {MOSI}]
set_max_capacitance  48 [get_ports {SE}]
set_min_capacitance  1 [get_ports {SE}]
set_max_transition  0.156837 [get_ports {SE}]
set_max_capacitance  48 [get_ports {SI}]
set_min_capacitance  1 [get_ports {SI}]
set_max_transition  0.156837 [get_ports {SI}]
set_max_capacitance  48 [get_ports {SS_n}]
set_min_capacitance  1 [get_ports {SS_n}]
set_max_transition  0.156837 [get_ports {SS_n}]
set_max_capacitance  96 [get_ports {scan_clk}]
set_min_capacitance  1 [get_ports {scan_clk}]
set_max_fanout  8 [get_ports {scan_clk}]
set_max_transition  0.232902 [get_ports {scan_clk}]
set_max_capacitance  48 [get_ports {scan_rst}]
set_min_capacitance  1 [get_ports {scan_rst}]
set_max_transition  0.156837 [get_ports {scan_rst}]
set_driving_cell -rise -min -lib_cell NBUFFX4 [get_ports {clk}]
set_driving_cell -fall -min -lib_cell NBUFFX4 [get_ports {clk}]
set_driving_cell -rise -max -lib_cell NBUFFX4 [get_ports {clk}]
set_driving_cell -fall -max -lib_cell NBUFFX4 [get_ports {clk}]
set_driving_cell -rise -min -lib_cell NBUFFX2 [get_ports {test_mode}]
set_driving_cell -fall -min -lib_cell NBUFFX2 [get_ports {test_mode}]
set_driving_cell -rise -max -lib_cell NBUFFX2 [get_ports {test_mode}]
set_driving_cell -fall -max -lib_cell NBUFFX2 [get_ports {test_mode}]
set_driving_cell -rise -min -lib_cell NBUFFX2 [get_ports {MOSI}]
set_driving_cell -fall -min -lib_cell NBUFFX2 [get_ports {MOSI}]
set_driving_cell -rise -max -lib_cell NBUFFX2 [get_ports {MOSI}]
set_driving_cell -fall -max -lib_cell NBUFFX2 [get_ports {MOSI}]
set_driving_cell -rise -min -lib_cell NBUFFX2 [get_ports {SE}]
set_driving_cell -fall -min -lib_cell NBUFFX2 [get_ports {SE}]
set_driving_cell -rise -max -lib_cell NBUFFX2 [get_ports {SE}]
set_driving_cell -fall -max -lib_cell NBUFFX2 [get_ports {SE}]
set_driving_cell -rise -min -lib_cell NBUFFX2 [get_ports {SI}]
set_driving_cell -fall -min -lib_cell NBUFFX2 [get_ports {SI}]
set_driving_cell -rise -max -lib_cell NBUFFX2 [get_ports {SI}]
set_driving_cell -fall -max -lib_cell NBUFFX2 [get_ports {SI}]
set_driving_cell -rise -min -lib_cell NBUFFX2 [get_ports {SS_n}]
set_driving_cell -fall -min -lib_cell NBUFFX2 [get_ports {SS_n}]
set_driving_cell -rise -max -lib_cell NBUFFX2 [get_ports {SS_n}]
set_driving_cell -fall -max -lib_cell NBUFFX2 [get_ports {SS_n}]
set_driving_cell -rise -min -lib_cell NBUFFX4 [get_ports {scan_clk}]
set_driving_cell -fall -min -lib_cell NBUFFX4 [get_ports {scan_clk}]
set_driving_cell -rise -max -lib_cell NBUFFX4 [get_ports {scan_clk}]
set_driving_cell -fall -max -lib_cell NBUFFX4 [get_ports {scan_clk}]
set_driving_cell -rise -min -lib_cell NBUFFX2 [get_ports {scan_rst}]
set_driving_cell -fall -min -lib_cell NBUFFX2 [get_ports {scan_rst}]
set_driving_cell -rise -max -lib_cell NBUFFX2 [get_ports {scan_rst}]
set_driving_cell -fall -max -lib_cell NBUFFX2 [get_ports {scan_rst}]
###############################################################################
# POCV Information
###############################################################################
