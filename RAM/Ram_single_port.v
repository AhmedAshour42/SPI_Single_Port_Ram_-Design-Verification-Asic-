module Ram #(
  parameter MEM_DEPTH = 256,
  parameter ADDRESS_SIZE = 8
) (
  input clk,
  input rst_n,
  input [ADDRESS_SIZE+1:0] din,
  input rx_valid,
  output reg [ADDRESS_SIZE-1:0] data_out,
  output reg tx_valid
);

integer i;
reg [ADDRESS_SIZE-1:0] mem [0:MEM_DEPTH-1];
reg [ADDRESS_SIZE-1:0] saved_reg_write;
reg [ADDRESS_SIZE-1:0] saved_reg_read;

reg read_data_active;  // stays high while we are in READ_DATA

always @(posedge clk or negedge rst_n) begin
  if (!rst_n) begin
    for (i = 0; i < MEM_DEPTH; i = i + 1) begin
      mem[i] <= 0;
    end
    tx_valid        <= 0;
    data_out        <= 0;
    saved_reg_write <= 0;
    saved_reg_read  <= 0;
    read_data_active <= 0;
  end
  else begin
    if (rx_valid) begin
      case (din[ADDRESS_SIZE+1:ADDRESS_SIZE])
        2'b00: begin
          saved_reg_write <= din[ADDRESS_SIZE-1:0];
          tx_valid <= 0;
          read_data_active <= 0;
        end
        2'b01: begin
          mem[saved_reg_write] <= din[ADDRESS_SIZE-1:0];
          tx_valid <= 0;
          read_data_active <= 0;
        end
        2'b10: begin
          saved_reg_read <= din[ADDRESS_SIZE-1:0];
          tx_valid <= 0;
          read_data_active <= 0;   // new address → reset READ_DATA activity
        end
        2'b11: begin
          if (!read_data_active) begin
            data_out <= mem[saved_reg_read];
            read_data_active <= 1; // first entry into READ_DATA
          end
          tx_valid <= 1;  // stay high as long as we’re in 2’b11
        end
        default: begin
          tx_valid <= 0;
          data_out <= 0;
          read_data_active <= 0;
        end
      endcase
    end
    else begin
      // if rx_valid is 0 → drop tx_valid
      tx_valid <= 0;
    end
  end
end

endmodule
