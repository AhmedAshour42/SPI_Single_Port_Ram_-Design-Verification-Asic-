module golden_wrapper(
  // Primary inputs
  input clk,
  input rst_n,
  input [7:0] data_out,  // Data to serialize (from serializer)
  input tx_valid,        // Transmit valid (from serializer)
  input SS_n,           // Slave select (active low)
  input MOSI,           // Master Out Slave In
  output rx_valid,      // Data reception valid

  // Outputs
  output [9:0] deserialized_data,

  // Output
  output MISO,       // Master In Slave Out
  /* -------------------- // Data input for DFT signals // -------------------- */
  input wire SI,
  input wire SE,
  input wire scan_clk,
  input wire scan_rst,
  input wire test_mode,
  output wire SO

);

wire CLK_MUX;
wire RST_MUX;

MUX_dft MUX_dft_clk(
  .IN_0(clk),
  .IN_1(scan_clk),
  .SEL(test_mode),
  .OUT(CLK_MUX)
);

MUX_dft MUX_dft_rst(
  .IN_0(rst_n),
  .IN_1(scan_rst),
  .SEL(test_mode),
  .OUT(RST_MUX)
);



// Instantiate SPI Slave Wrapper (Receiver)
spi_slave_wrapper spi_slave_inst (
  .clk(CLK_MUX),
  .rst_n(RST_MUX),
  .MOSI(MOSI),
  .SS_n(SS_n),
  .rx_valid(rx_valid),
  .data_out(deserialized_data)
);

// Instantiate Serializer (Transmitter)
serializer serializer_inst (
  .clk(CLK_MUX),
  .rst_n(RST_MUX),
  .data_out(data_out),        // 8-bit data to transmit
  .tx_valid(tx_valid),
  .MISO(MISO)
);

// MISO output control: only drive when slave is selected and transmitting
//sign MISO = (!SS_n && tx_valid) ? serializer_miso : 1'bz;

endmodule
