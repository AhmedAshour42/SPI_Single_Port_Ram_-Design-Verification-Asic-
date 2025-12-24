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
  output MISO           // Master In Slave Out
);

// Internal wires for SPI Slave Wrapper
//re rx_valid;
//re [9:0] deserialized_data;

// Internal wires for Serializer
//wire serializer_miso;

// Instantiate SPI Slave Wrapper (Receiver)
spi_slave_wrapper spi_slave_inst (
  .clk(clk),
  .rst_n(rst_n),
  .MOSI(MOSI),
  .SS_n(SS_n),
  .rx_valid(rx_valid),
  .data_out(deserialized_data)
);

// Instantiate Serializer (Transmitter)
serializer serializer_inst (
  .clk(clk),
  .rst_n(rst_n),
  .data_out(data_out),        // 8-bit data to transmit
  .tx_valid(tx_valid),
  .MISO(MISO)
);

// MISO output control: only drive when slave is selected and transmitting
//sign MISO = (!SS_n && tx_valid) ? serializer_miso : 1'bz;

endmodule
