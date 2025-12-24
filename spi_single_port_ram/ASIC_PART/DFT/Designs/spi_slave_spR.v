module spi_slave_spR #(
  parameter MEM_DEPTH = 256,
  parameter ADDRESS_SIZE = 8
) (
  // Primary I/O
  input  clk,
  input  rst_n,
  input  MOSI,
  input  SS_n,
  output MISO,
  
  // DFT Ports
  input  test_mode,
  input  SE,
  input  scan_clk,
  input  scan_rst,
  input  SI,            // Scan Input for golden_wrapper
  output wire SO

);

  // Internal signals
  wire [9:0] deserialized_data;
  wire rx_valid;
  wire [ADDRESS_SIZE-1:0] ram_data_out;
  wire tx_valid;
  wire clk_mux, rst_n_mux;
  wire SO_combined;     // Combined scan output if chained

  // Clock/Reset Muxing
  MUX_dft clk_mux_inst (.IN_0(clk), .IN_1(scan_clk), .SEL(test_mode), .OUT(clk_mux));
  MUX_dft rst_mux_inst (.IN_0(rst_n), .IN_1(scan_rst), .SEL(test_mode), .OUT(rst_n_mux));

  // RAM with separate scan chain
  Ram #(
    .MEM_DEPTH(MEM_DEPTH),
    .ADDRESS_SIZE(ADDRESS_SIZE)
  ) ram_inst (
    .clk(clk_mux),
    .rst_n(rst_n_mux),
    .din(deserialized_data),
    .rx_valid(rx_valid),
    .data_out(ram_data_out),
    .tx_valid(tx_valid)
  );

  // golden_wrapper with its own scan chain
  golden_wrapper golden_inst (
    .clk(clk_mux),
    .rst_n(rst_n_mux),
    .data_out(ram_data_out),
    .tx_valid(tx_valid),
    .SS_n(SS_n),
    .MOSI(MOSI),
    .rx_valid(rx_valid),
    .deserialized_data(deserialized_data),
    .MISO(MISO)
   
  );

  // Optional: Chain them together internally
  // assign SO_combined = SO_golden;  // Or chain: golden_wrapper -> RAM
  // assign SO = test_mode ? SO_combined : 1'b0;

endmodule
