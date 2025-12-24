module serializer(
  input clk,
  input rst_n,
  input [7:0] data_out,  // 8-bit data output
  input tx_valid,
  output reg MISO
);

reg [3:0] counter;  // Counter for 8 bits + some margin

always @(posedge clk or negedge rst_n) begin
  if (!rst_n) begin
    counter <= 4'd0;
    MISO <= 1'b0;
  end
  else begin
    if (tx_valid) begin
      if (counter < 8) begin  // Send 8 bits
        MISO <= data_out[7-counter];  // Send MSB first
        counter <= counter + 1;
      end
      else begin
        counter <= 4'd0;
        MISO <= 1'b0;
      end
    end
    else begin
      counter <= 4'd0;
      MISO <= 1'b0;
    end
  end
end

endmodule
