###################################################################

# Created by write_sdc on Tue Dec 23 06:10:16 2025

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
set_driving_cell -lib_cell NBUFFX2 [get_ports test_mode]
set_driving_cell -lib_cell NBUFFX2 [get_ports SE]
set_driving_cell -lib_cell NBUFFX4 [get_ports scan_clk]
set_driving_cell -lib_cell NBUFFX2 [get_ports scan_rst]
set_driving_cell -lib_cell NBUFFX2 [get_ports SI]
set_load -pin_load 1 [get_ports MISO]
set_load -pin_load 1.5 [get_ports SO]
set_max_fanout 8 [get_ports clk]
set_max_fanout 8 [get_ports scan_clk]
set_max_transition 0.3 [get_ports clk]
set_max_transition 0.3 [get_ports scan_clk]
set_case_analysis 0 [get_ports test_mode]
create_clock [get_ports clk]  -period 20  -waveform {0 10}
set_clock_latency -source 1  [get_clocks clk]
set_clock_uncertainty 0.15  [get_clocks clk]
set_clock_transition -min -fall 0.1 [get_clocks clk]
set_clock_transition -min -rise 0.1 [get_clocks clk]
set_clock_transition -max -fall 0.1 [get_clocks clk]
set_clock_transition -max -rise 0.1 [get_clocks clk]
create_clock [get_ports scan_clk]  -period 20  -waveform {0 10}
set_clock_latency -source 1  [get_clocks scan_clk]
set_clock_uncertainty 0.15  [get_clocks scan_clk]
set_clock_transition -min -fall 0.1 [get_clocks scan_clk]
set_clock_transition -min -rise 0.1 [get_clocks scan_clk]
set_clock_transition -max -fall 0.1 [get_clocks scan_clk]
set_clock_transition -max -rise 0.1 [get_clocks scan_clk]
set_false_path   -from [get_ports rst_n]
set_false_path   -from [get_ports scan_rst]
set_false_path   -from [get_ports SE]
set_false_path   -from [get_ports test_mode]
set_input_delay -clock clk  -max 3  [get_ports MOSI]
set_input_delay -clock clk  -min 0.5  [get_ports MOSI]
set_input_delay -clock clk  -max 3  [get_ports SS_n]
set_input_delay -clock clk  -min 0.5  [get_ports SS_n]
set_input_delay -clock scan_clk  -max 5  [get_ports SI]
set_input_delay -clock scan_clk  -min 1  [get_ports SI]
set_input_delay -clock scan_clk  -max 5  [get_ports SE]
set_input_delay -clock scan_clk  -min 1  [get_ports SE]
set_input_delay -clock scan_clk  -max 5  [get_ports test_mode]
set_input_delay -clock scan_clk  -min 1  [get_ports test_mode]
set_input_delay -clock scan_clk  -max 5  [get_ports scan_rst]
set_input_delay -clock scan_clk  -min 1  [get_ports scan_rst]
set_output_delay -clock clk  -max 3  [get_ports MISO]
set_output_delay -clock clk  -min 0.5  [get_ports MISO]
set_output_delay -clock scan_clk  -max 5  [get_ports SO]
set_output_delay -clock scan_clk  -min 1  [get_ports SO]
set_clock_groups  -asynchronous -name clk_1  -group [get_clocks clk] -group    \
[get_clocks scan_clk]
