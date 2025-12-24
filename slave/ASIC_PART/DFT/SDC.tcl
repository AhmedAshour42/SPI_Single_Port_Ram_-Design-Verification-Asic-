# ============================================================================
# SECTION 5: TIMING CONSTRAINTS (SDC)
# ============================================================================

# Pre-layout wire load model (SAED90nm)
set_wire_load_mode enclosed

# Clock definition (20 ns period)   normal clk
create_clock -name clk -period 20.0 -waveform {0 10} [get_ports clk]
set_clock_uncertainty 0.15 [get_clocks clk]
set_clock_latency -source 1.0 [get_clocks clk]
set_clock_transition 0.1 [get_clocks clk]


# DFT clk part

create_clock -name clk_dft -period 20.0 -waveform {0 10} [get_ports scan_clk]
set_clock_uncertainty 0.15 [get_clocks clk_dft]
set_clock_latency -source 1.0 [get_clocks clk_dft]
set_clock_transition 0.1 [get_clocks clk_dft]



# ------------------------------
# Input delays (exclude reset)
# ------------------------------
# List all input ports you want to constrain
set input_ports {MOSI SS_n tx_valid data_out[*]}  ;# Excluding clk and rst_n
set input_ports_dft {SI SE test_mode}

set_input_delay -clock clk -max 3.0 $input_ports
set_input_delay -clock clk -min 0.5 $input_ports


#/* ------------------------------- # DFT part ------------------------------- */

set_input_delay -clock clk_dft -max 3.0 $input_ports_dft
set_input_delay -clock clk_dft -min 0.5 $input_ports_dft

# ------------------------------
# Output delays
# ------------------------------
# List all output ports you want to constrain
set output_ports {MISO rx_valid deserialized_data[*]}  ;# Excluding clk
set output_ports_dft {SO}

set_output_delay -clock clk -max 3.0 $output_ports
set_output_delay -clock clk -min 0.5 $output_ports

set_output_delay -clock clk_dft -max 3.0 $output_ports_dft
set_output_delay -clock clk_dft -min 0.5 $output_ports_dft

# ------------------------------
# Driving cells and loads
# ------------------------------
set_driving_cell -lib_cell NBUFFX4 [get_ports clk]
set_driving_cell -lib_cell NBUFFX2 {MOSI SS_n tx_valid data_out[*]}  ;# Explicit list

# Driving cell for DFT
set_driving_cell -lib_cell NBUFFX4 [get_ports scan_clk]
set_driving_cell -lib_cell NBUFFX2 {SI SE test_mode}


set_load 1.0 {MISO rx_valid deserialized_data[*]}

# ------------------------------ DFT part ------------------------------
set_load 1.0 {SO}


#dont touch
set_dont_touch_network [get_clocks {clk clk_dft}]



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

