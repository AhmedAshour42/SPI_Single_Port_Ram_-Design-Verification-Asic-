# ============================================================================ 
# SECTION 5: TIMING CONSTRAINTS (SDC)
# ============================================================================

# Pre-layout wire load model (SAED90nm)
set_wire_load_mode enclosed

# Clock definition (20 ns period)
create_clock -name clk -period 20.0 -waveform {0 10} [get_ports clk]
set_clock_uncertainty 0.15 [get_clocks clk]
set_clock_latency -source 1.0 [get_clocks clk]
set_clock_transition 0.1 [get_clocks clk]

# ------------------------------
# Input delays (exclude reset)
# ------------------------------
# List all input ports you want to constrain
set input_ports {MOSI SS_n tx_valid data_out[*]}  ;# Excluding clk and rst_n

set_input_delay -clock clk -max 3.0 $input_ports
set_input_delay -clock clk -min 0.5 $input_ports

# ------------------------------
# Output delays
# ------------------------------
# List all output ports you want to constrain
set output_ports {MISO rx_valid deserialized_data[*]}  ;# Excluding clk

set_output_delay -clock clk -max 3.0 $output_ports
set_output_delay -clock clk -min 0.5 $output_ports

# ------------------------------
# Driving cells and loads
# ------------------------------
set_driving_cell -lib_cell NBUFFX4 [get_ports clk]
set_driving_cell -lib_cell NBUFFX2 {MOSI SS_n tx_valid data_out[*]}  ;# Explicit list
set_load 1.0 {MISO rx_valid deserialized_data[*]}

# ------------------------------
# Design rules
# ------------------------------
set_max_transition 0.5 [current_design]
set_max_capacitance 10 [current_design]
set_max_fanout 16 [current_design]

# ------------------------------
# Timing exceptions
# ------------------------------
set_false_path -from [get_ports rst_n]

