interface Ram_interface(
  input clk
);
logic [9:0] din;
logic rx_valid;
logic [7:0] data_out;
logic tx_valid;
logic rst_n;
endinterface //Ram_interface
