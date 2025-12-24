// Start of spi_slave_spR.v

module spi_slave_spR #(
  parameter MEM_DEPTH = 256,
  parameter ADDRESS_SIZE = 8
) (
  input  clk,
  input  rst_n,
  input  MOSI,   // Serial data in
  input  SS_n,   // Slave select (active low)
  output MISO    // Serial data out
);

  // Internal signals
  wire [9:0] deserialized_data;   // From golden_wrapper
  wire rx_valid;                  // From golden_wrapper
  wire [ADDRESS_SIZE-1:0] ram_data_out; // From RAM
  wire tx_valid;                  // From RAM

  // === Instantiate RAM ===
  Ram #(
    .MEM_DEPTH(MEM_DEPTH),
    .ADDRESS_SIZE(ADDRESS_SIZE)
  ) ram_inst (
    .clk(clk),
    .rst_n(rst_n),
    .din(deserialized_data),   // 10-bit input from deserializer
    .rx_valid(rx_valid),       // Handshake from golden_wrapper
    .data_out(ram_data_out),   // 8-bit data back to serializer
    .tx_valid(tx_valid)        // TX valid to serializer
  );

  // === Instantiate golden_wrapper (Deserializer + Serializer) ===
  golden_wrapper golden_inst (
    .clk(clk),
    .rst_n(rst_n),
    .data_out(ram_data_out),       // Data from RAM -> serializer
    .tx_valid(tx_valid),           // Valid signal from RAM -> serializer
    .SS_n(SS_n),
    .MOSI(MOSI),
    .rx_valid(rx_valid),           // Handshake to RAM
    .deserialized_data(deserialized_data), // From deserializer -> RAM
    .MISO(MISO)                    // Output to master
  );

endmodule

// End of spi_slave_spR.v
