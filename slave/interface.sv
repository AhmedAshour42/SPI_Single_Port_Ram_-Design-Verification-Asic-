interface slave_interface(input clk);
logic rst_n;
logic [7:0] data_out;
logic tx_valid;
logic SS_n;
logic MOSI;
logic MISO;
logic [9:0]deserialized_data;
logic rx_valid;

endinterface
