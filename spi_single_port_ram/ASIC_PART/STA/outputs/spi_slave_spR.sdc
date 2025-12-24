###################################################################

# Created by write_sdc on Sun Dec 21 18:14:14 2025

###################################################################
set sdc_version 2.1

set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA
set_wire_load_mode enclosed
set_max_fanout 16 [current_design]
set_max_capacitance 10 [current_design]
set_max_transition 0.5 [current_design]
set_driving_cell -lib_cell NBUFFX4 [get_ports clk]
set_driving_cell -lib_cell NBUFFX2 [get_ports MOSI]
set_driving_cell -lib_cell NBUFFX2 [get_ports SS_n]
set_load -pin_load 1 [get_ports MISO]
create_clock [get_ports clk]  -period 20  -waveform {0 10}
set_clock_latency -source 1  [get_clocks clk]
set_clock_uncertainty 0.15  [get_clocks clk]
set_clock_transition -max -rise 0.1 [get_clocks clk]
set_clock_transition -max -fall 0.1 [get_clocks clk]
set_clock_transition -min -rise 0.1 [get_clocks clk]
set_clock_transition -min -fall 0.1 [get_clocks clk]
set_false_path   -from [get_ports rst_n]
set_input_delay -clock clk  -max 3  [get_ports MOSI]
set_input_delay -clock clk  -min 0.5  [get_ports MOSI]
set_input_delay -clock clk  -max 3  [get_ports SS_n]
set_input_delay -clock clk  -min 0.5  [get_ports SS_n]
set_output_delay -clock clk  -max 3  [get_ports MISO]
set_output_delay -clock clk  -min 0.5  [get_ports MISO]
