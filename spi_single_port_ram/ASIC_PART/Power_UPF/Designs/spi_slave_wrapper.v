module spi_slave_wrapper (
  // Primary inputs
  input clk,
  input rst_n,
  input MOSI,           // Serial data input from master
  input SS_n,           // Slave select (active low)

  // Outputs
  output rx_valid,      // Data reception valid
  output [9:0] data_out // Received data
);

// Internal wires connecting DEserializer to slave_ram
wire enable_Idle;
wire enable_hold_address;
wire enable_write_data;
wire enable_read_address;
wire enable_read_data;
wire Done;

// Instantiate DEserializer
DEserializer deserializer_inst (
  .clk(clk),
  .rst_n(rst_n),
  .MOSI(MOSI),
  .SS_n(SS_n),
  .enable_Idle(enable_Idle),
  .enable_hold_address(enable_hold_address),
  .enable_write_data(enable_write_data),
  .enable_read_address(enable_read_address),
  .enable_read_data(enable_read_data),
  .Done(Done),
  .data_out(data_out)
);

// Instantiate slave_ram
slave_ram slave_ram_inst (
  .clk(clk),
  .rst_n(rst_n),
  .enable_Idle(enable_Idle),
  .enable_hold_address(enable_hold_address),
  .enable_write_data(enable_write_data),
  .enable_read_address(enable_read_address),
  .enable_read_data(enable_read_data),
  .Done(Done),
  .rx_valid(rx_valid)
);

endmodule
