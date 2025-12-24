################################################################################
#
# Design name:  CTS_DONE
#
# Created by icc2 write_sdc on Thu Dec 25 06:41:23 2025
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

# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 27
set_case_analysis 0 [get_ports {test_mode}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 28; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 29
create_clock -name clk -period 20 -waveform {0 10} [get_ports {clk}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 35; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 36
create_clock -name scan_clk -period 20 -waveform {0 10} [get_ports {scan_clk}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 62
set_clock_groups -name clk_1 -asynchronous -group [get_clocks {clk}] -group \
    [get_clocks {scan_clk}]
set_propagated_clock [get_clocks {clk}]
set_propagated_clock [get_clocks {scan_clk}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 42
set_false_path -from [get_ports {rst_n test_mode SE scan_rst}]
set_load -pin_load 1 [get_ports {MISO}]
set_load -pin_load 1.5 [get_ports {SO}]
set_clock_latency -source 1 [get_clocks {clk}]
set_clock_latency -source 1 [get_clocks {scan_clk}]
# Set latency for io paths.
# -origin user
set_clock_latency -min 5.06163 [get_clocks {clk}]
# -origin user
set_clock_latency -max 5.18562 [get_clocks {clk}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {clk}]
set_clock_uncertainty 0.15 [get_clocks {clk}]
set_clock_uncertainty 0.15 [get_clocks {scan_clk}]
set_clock_transition 0.1 [get_clocks {clk}]
set_clock_transition 0.1 [get_clocks {scan_clk}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 13; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/PNR/CTS/cts_icc2.tcl, \
#   line 33; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/PNR/CTS/cts_icc2.tcl, \
#   line 34
set_input_transition -rise 0.3 [get_ports {clk}]
set_input_transition -fall 0.2 [get_ports {clk}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 14
set_driving_cell -lib_cell NBUFFX2 [get_ports {MOSI}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 15
set_driving_cell -lib_cell NBUFFX2 [get_ports {SS_n}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 16
set_driving_cell -lib_cell NBUFFX2 [get_ports {test_mode}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 17
set_driving_cell -lib_cell NBUFFX2 [get_ports {SE}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 18; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/PNR/CTS/cts_icc2.tcl, \
#   line 33; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/PNR/CTS/cts_icc2.tcl, \
#   line 34
set_input_transition -rise 0.3 [get_ports {scan_clk}]
set_input_transition -fall 0.2 [get_ports {scan_clk}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 19
set_driving_cell -lib_cell NBUFFX2 [get_ports {scan_rst}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 20
set_driving_cell -lib_cell NBUFFX2 [get_ports {SI}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 52; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 53
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {MOSI}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {MOSI}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 54; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 55
set_input_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {SS_n}]
set_input_delay -clock [get_clocks {clk}] -max 3 [get_ports {SS_n}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 58; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 59
set_output_delay -clock [get_clocks {clk}] -min 0.5 [get_ports {MISO}]
set_output_delay -clock [get_clocks {clk}] -max 3 [get_ports {MISO}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 50; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 51
set_input_delay -clock [get_clocks {scan_clk}] -min 1 [get_ports {test_mode}]
set_input_delay -clock [get_clocks {scan_clk}] -max 5 [get_ports {test_mode}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 48; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 49
set_input_delay -clock [get_clocks {scan_clk}] -min 1 [get_ports {SE}]
set_input_delay -clock [get_clocks {scan_clk}] -max 5 [get_ports {SE}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 46; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 47
set_input_delay -clock [get_clocks {scan_clk}] -min 1 [get_ports {scan_rst}]
set_input_delay -clock [get_clocks {scan_clk}] -max 5 [get_ports {scan_rst}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 56; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 57
set_input_delay -clock [get_clocks {scan_clk}] -min 1 [get_ports {SI}]
set_input_delay -clock [get_clocks {scan_clk}] -max 5 [get_ports {SI}]
# /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 60; \
#   /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/spi_single_port_ram/ASIC_PART/DFT/netlist/spi_slave_spR_scan.sdc, \
#   line 61
set_output_delay -clock [get_clocks {scan_clk}] -min 1 [get_ports {SO}]
set_output_delay -clock [get_clocks {scan_clk}] -max 5 [get_ports {SO}]
set_max_transition 0.5 [current_design]
set_max_transition 0.3 [get_ports {clk}]
set_max_transition 0.3 [get_ports {scan_clk}]
set_max_transition 0.1 [get_clocks {clk}] -clock_path
set_max_transition 0.1 [get_clocks {scan_clk}] -clock_path
set_max_capacitance 10 [current_design]
