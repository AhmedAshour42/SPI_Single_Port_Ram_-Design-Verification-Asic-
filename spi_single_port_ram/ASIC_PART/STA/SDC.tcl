# ============================================================================
# SECTION 5: TIMING CONSTRAINTS (SDC)
# Top Module: spi_slave_spR
# ============================================================================

##############################################
# Pre-layout wire load model
##############################################
set_wire_load_mode enclosed

##############################################
# Clock definition (20 ns)
##############################################
create_clock -name clk -period 20.0 -waveform {0 10} [get_ports clk]

set_clock_uncertainty 0.15   [get_clocks clk]
set_clock_latency    -source 1.0 [get_clocks clk]
set_clock_transition 0.1    [get_clocks clk]

##############################################
# Input delays (exclude clk, rst_n)
##############################################
set input_ports {MOSI SS_n}

set_input_delay -clock clk -max 3.0 [get_ports $input_ports]
set_input_delay -clock clk -min 0.5 [get_ports $input_ports]

##############################################
# Output delays
##############################################
set output_ports {MISO}

set_output_delay -clock clk -max 3.0 [get_ports $output_ports]
set_output_delay -clock clk -min 0.5 [get_ports $output_ports]

##############################################
# Driving cells
##############################################
set_driving_cell -lib_cell NBUFFX4 [get_ports clk]
set_driving_cell -lib_cell NBUFFX2 [get_ports $input_ports]

##############################################
# Output loads
##############################################
set_load 1.0 [get_ports $output_ports]

##############################################
# Design rules
##############################################
set_max_transition  0.5 [current_design]
set_max_capacitance 10  [current_design]
set_max_fanout      16  [current_design]

##############################################
# Timing exceptions
##############################################
set_false_path -from [get_ports rst_n]

