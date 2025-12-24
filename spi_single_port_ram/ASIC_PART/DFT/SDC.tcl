# SDC Constraints for spi_slave_spR

# Pre-layout wire load model
set_wire_load_mode enclosed

# Functional Clock (20 ns period - 50MHz)
create_clock -name clk -period 20.0 -waveform {0 10} [get_ports clk]
set_clock_uncertainty 0.15 [get_clocks clk]
set_clock_latency -source 1.0 [get_clocks clk]
set_clock_transition 0.1 [get_clocks clk]

# DFT/Scan Clock
create_clock -name scan_clk -period 20.0 -waveform {0 10} [get_ports scan_clk]
set_clock_uncertainty 0.15 [get_clocks scan_clk]
set_clock_latency -source 1.0 [get_clocks scan_clk]
set_clock_transition 0.1 [get_clocks scan_clk]

# Define clock groups
set_clock_groups -asynchronous -group [get_clocks clk] -group [get_clocks scan_clk]

# Input delays
set func_input_ports {MOSI SS_n}
set_input_delay -clock clk -max 3.0 $func_input_ports
set_input_delay -clock clk -min 0.5 $func_input_ports

set dft_input_ports {SI SE test_mode scan_rst}
set_input_delay -clock scan_clk -max 5.0 $dft_input_ports
set_input_delay -clock scan_clk -min 1.0 $dft_input_ports

# Output delays
set func_output_ports {MISO}
set_output_delay -clock clk -max 3.0 $func_output_ports
set_output_delay -clock clk -min 0.5 $func_output_ports

set dft_output_ports {SO}
set_output_delay -clock scan_clk -max 5.0 $dft_output_ports
set_output_delay -clock scan_clk -min 1.0 $dft_output_ports

# Driving cells
set_driving_cell -lib_cell NBUFFX4 [get_ports clk]
set_driving_cell -lib_cell NBUFFX4 [get_ports scan_clk]
set_driving_cell -lib_cell NBUFFX2 [get_ports {MOSI SS_n}]
set_driving_cell -lib_cell NBUFFX2 [get_ports {SI SE test_mode scan_rst}]

# Loads
set_load 1.0 [get_ports MISO]
set_load 1.5 [get_ports SO]

# Don't touch
set_dont_touch_network [get_clocks {clk scan_clk}]

# Design rules
set_max_transition 0.5 [current_design]
set_max_capacitance 10 [current_design]
set_max_fanout 16 [current_design]
set_max_transition 0.3 [get_ports clk]
set_max_transition 0.3 [get_ports scan_clk]
set_max_fanout 8 [get_ports clk]
set_max_fanout 8 [get_ports scan_clk]

# Timing exceptions
set_false_path -from [get_ports rst_n]
set_false_path -from [get_ports scan_rst]
set_false_path -from [get_ports SE]
set_false_path -from [get_ports test_mode]
set_case_analysis 0 [get_ports test_mode]

# Save constraints
write_sdc ${REPORT_DIR}/spi_slave_spR_constraints.sdc
