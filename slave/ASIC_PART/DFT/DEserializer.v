module DEserializer (
  input  clk,
  input rst_n,
  input MOSI,  // serial input From Master
  input SS_n,  // enable FRom MaSter to slave
  output reg enable_Idle,
  output reg enable_hold_address,
  output reg enable_write_data,
  output reg enable_read_address,
  output reg enable_read_data,
  output reg Done,
  output reg [9:0] data_out,
  /* ----------------------- // Parts of DFT sifnals // ----------------------- */
  input wire SI
);

reg [3:0] counter;

always @(posedge clk or negedge rst_n) begin
  if(!rst_n) begin
    counter <= 4'd0;
    enable_Idle <= 1'b1;
    enable_hold_address <= 1'b0;
    enable_write_data <= 1'b0;
    enable_read_address <= 1'b0;
    enable_read_data <= 1'b0;
    data_out <= 10'd0;
    Done <= 1'b0;
  end
  else if (SS_n) begin  // Slave not selected - go to idle
    enable_Idle <= 1'b1;
    enable_hold_address <= 1'b0;
    enable_write_data <= 1'b0;
    enable_read_address <= 1'b0;
    enable_read_data <= 1'b0;
    counter <= 4'd0;
    Done <= 1'b0;
  end
  else begin  // Slave selected - receive data
    enable_Idle <= 1'b0;

    if (counter < 10) begin
      // Shift in data
      data_out <= {data_out[8:0], MOSI};

      // After receiving first 2 bits, decode operation
      if (counter == 1) begin  // Check at counter=1 since we have 2 bits now
        case ({data_out[0], MOSI})  // First bit is data_out[0], second is current MOSI
          2'b00: begin
            enable_hold_address <= 1'b1;
            enable_write_data <= 1'b0;
            enable_read_address <= 1'b0;
            enable_read_data <= 1'b0;
          end
          2'b01: begin
            enable_hold_address <= 1'b0;
            enable_write_data <= 1'b1;
            enable_read_address <= 1'b0;
            enable_read_data <= 1'b0;
          end
          2'b10: begin
            enable_hold_address <= 1'b0;
            enable_write_data <= 1'b0;
            enable_read_address <= 1'b1;
            enable_read_data <= 1'b0;
          end
          2'b11: begin
            enable_hold_address <= 1'b0;
            enable_write_data <= 1'b0;
            enable_read_address <= 1'b0;
            enable_read_data <= 1'b1;
          end
        endcase
      end

      // When all 10 bits received
      if (counter == 9) begin
        Done <= 1'b1;
        counter <= 4'd0;
      end
      else begin
        counter <= counter + 1;
        Done <= 1'b0;
      end
    end
  end
end

endmodule
