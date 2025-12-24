################################################################################
#
# Design name:  PL_DONE
#
# Created by icc2 write_sdc on Sun Dec 21 00:31:23 2025
#
################################################################################

set sdc_version 2.1
set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000000
# capacitive_load_unit    : 1e-15
# voltage_unit            : 1
# current_unit            : 1e-06
# power_unit              : 1e-12
################################################################################


# Mode: default
# Corner: default
# Scenario: default

# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 42; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 43
create_clock -name clk -period 20 -waveform {0 10} [get_ports {clk}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 49; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 50
create_clock -name clk_dft -period 20 -waveform {0 10} [get_ports {scan_clk}]
set_propagated_clock [get_clocks {clk}]
set_propagated_clock [get_clocks {clk_dft}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 56
set_false_path -from [get_ports {rst_n}]
set_load -pin_load 1 [get_ports {rx_valid}]
set_load -pin_load 1 [get_ports {deserialized_data[9]}]
set_load -pin_load 1 [get_ports {deserialized_data[8]}]
set_load -pin_load 1 [get_ports {deserialized_data[7]}]
set_load -pin_load 1 [get_ports {deserialized_data[6]}]
set_load -pin_load 1 [get_ports {deserialized_data[5]}]
set_load -pin_load 1 [get_ports {deserialized_data[4]}]
set_load -pin_load 1 [get_ports {deserialized_data[3]}]
set_load -pin_load 1 [get_ports {deserialized_data[2]}]
set_load -pin_load 1 [get_ports {deserialized_data[1]}]
set_load -pin_load 1 [get_ports {deserialized_data[0]}]
set_load -pin_load 1 [get_ports {MISO}]
set_load -pin_load 1 [get_ports {SO}]
set_clock_latency -source 1 [get_clocks {clk}]
set_clock_latency -source 1 [get_clocks {clk_dft}]
# Set latency for io paths.
# -origin user
set_clock_latency -min 0.673504 [get_clocks {clk}]
# -origin user
set_clock_latency -max 0.693169 [get_clocks {clk}]
# -origin user
set_clock_latency -min 0.681114 [get_clocks {clk_dft}]
# -origin user
set_clock_latency -max 0.700951 [get_clocks {clk_dft}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {clk}]
set_propagated_clock  [get_ports {scan_clk}]
set_clock_uncertainty 0.15 [get_clocks {clk}]
set_clock_uncertainty 0.15 [get_clocks {clk_dft}]
set_clock_transition 0.1 [get_clocks {clk}]
set_clock_transition 0.1 [get_clocks {clk_dft}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 13
set_input_transition -rise 0.3 [get_ports {clk}]
set_input_transition -fall 0.2 [get_ports {clk}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 14
set_driving_cell -lib_cell NBUFFX2 [get_ports {data_out[7]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 15
set_driving_cell -lib_cell NBUFFX2 [get_ports {data_out[6]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 16
set_driving_cell -lib_cell NBUFFX2 [get_ports {data_out[5]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 17
set_driving_cell -lib_cell NBUFFX2 [get_ports {data_out[4]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 18
set_driving_cell -lib_cell NBUFFX2 [get_ports {data_out[3]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 19
set_driving_cell -lib_cell NBUFFX2 [get_ports {data_out[2]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 20
set_driving_cell -lib_cell NBUFFX2 [get_ports {data_out[1]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 21
set_driving_cell -lib_cell NBUFFX2 [get_ports {data_out[0]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 22
set_driving_cell -lib_cell NBUFFX2 [get_ports {tx_valid}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 23
set_driving_cell -lib_cell NBUFFX2 [get_ports {SS_n}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 24
set_driving_cell -lib_cell NBUFFX2 [get_ports {MOSI}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 25
set_driving_cell -lib_cell NBUFFX2 [get_ports {SI}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 26
set_driving_cell -lib_cell NBUFFX2 [get_ports {SE}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 27
set_input_transition -rise 0.3 [get_ports {scan_clk}]
set_input_transition -fall 0.2 [get_ports {scan_clk}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 28
set_driving_cell -lib_cell NBUFFX2 [get_ports {test_mode}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 63; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 64
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {data_out[7]}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {data_out[7]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 65; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 66
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {data_out[6]}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {data_out[6]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 67; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 68
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {data_out[5]}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {data_out[5]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 69; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 70
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {data_out[4]}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {data_out[4]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 71; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 72
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {data_out[3]}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {data_out[3]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 73; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 74
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {data_out[2]}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {data_out[2]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 75; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 76
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {data_out[1]}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {data_out[1]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 77; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 78
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {data_out[0]}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {data_out[0]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 61; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 62
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {tx_valid}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {tx_valid}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 59; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 60
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {SS_n}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {SS_n}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 57; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 58
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {MOSI}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {MOSI}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 87; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 88
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {rx_valid}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports {rx_valid}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 89; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 90
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports \
    {deserialized_data[9]}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports \
    {deserialized_data[9]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 91; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 92
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports \
    {deserialized_data[8]}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports \
    {deserialized_data[8]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 93; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 94
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports \
    {deserialized_data[7]}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports \
    {deserialized_data[7]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 95; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 96
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports \
    {deserialized_data[6]}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports \
    {deserialized_data[6]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 97; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 98
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports \
    {deserialized_data[5]}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports \
    {deserialized_data[5]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 99; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 100
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports \
    {deserialized_data[4]}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports \
    {deserialized_data[4]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 101; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 102
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports \
    {deserialized_data[3]}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports \
    {deserialized_data[3]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 103; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 104
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports \
    {deserialized_data[2]}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports \
    {deserialized_data[2]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 105; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 106
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports \
    {deserialized_data[1]}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports \
    {deserialized_data[1]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 107; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 108
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports \
    {deserialized_data[0]}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports \
    {deserialized_data[0]}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 85; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 86
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {MISO}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports {MISO}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 79; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 80
set_input_delay -clock [get_clocks {clk_dft}] -min 0.5 [get_ports {SI}]
set_input_delay -clock [get_clocks {clk_dft}] -max 3 [get_ports {SI}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 81; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 82
set_input_delay -clock [get_clocks {clk_dft}] -min 0.5 [get_ports {SE}]
set_input_delay -clock [get_clocks {clk_dft}] -max 3 [get_ports {SE}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 83; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 84
set_input_delay -clock [get_clocks {clk_dft}] -min 0.5 [get_ports {test_mode}]
set_input_delay -clock [get_clocks {clk_dft}] -max 3 [get_ports {test_mode}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 109; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/ASIC_PART/DFT/netlist/golden_wrapper_scan.sdc, \
#   line 110
set_output_delay -clock [get_clocks {clk_dft}] -min 0.5 [get_ports {SO}]
set_output_delay -clock [get_clocks {clk_dft}] -max 3 [get_ports {SO}]
set_max_transition 0.5 [current_design]
set_max_transition 0.1 [get_clocks {clk}] -clock_path
set_max_transition 0.1 [get_clocks {clk_dft}] -clock_path
set_max_capacitance 10 [current_design]
