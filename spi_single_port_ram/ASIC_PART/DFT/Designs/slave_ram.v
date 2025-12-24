module slave_ram (
  input clk,
  input rst_n,
  input enable_Idle,           // Keep if needed for specific functionality
  input enable_hold_address,
  input enable_write_data,
  input enable_read_address,
  input enable_read_data,
  input Done,
  output rx_valid
);

reg [2:0] current_state;
reg [2:0] next_state;

parameter IDLE = 3'd0;
parameter HOLD_ADDRESS = 3'd1;
parameter WRITE_DATA = 3'd2;
parameter READ_ADDRESS = 3'd3;
parameter READ_DATA = 3'd4;

// State register (current state)
always @(posedge clk or negedge rst_n) begin
  if (!rst_n) begin
    current_state <= IDLE;
  end
  else begin
    current_state <= next_state;
  end
end

// Next state logic
always @(*) begin
  // Default: stay in current state
  next_state = current_state;

  case (current_state)
    IDLE: begin
      if (enable_hold_address) begin
        next_state = HOLD_ADDRESS;
      end
      else if (enable_write_data) begin
        next_state = WRITE_DATA;
      end
      else if (enable_read_address) begin
        next_state = READ_ADDRESS;
      end
      else if (enable_read_data) begin
        next_state = READ_DATA;
      end
      // Use enable_Idle if you want explicit control
      else if (enable_Idle) begin
        next_state = IDLE;  // Explicitly stay in IDLE
      end
    end

    HOLD_ADDRESS: begin
      if (Done) begin
        next_state = IDLE;
      end
    end

    WRITE_DATA: begin
      if (Done) begin
        next_state = IDLE;
      end
    end

    READ_ADDRESS: begin
      if (Done) begin
        next_state = IDLE;
      end
    end

    READ_DATA: begin
      if (Done) begin
        next_state = IDLE;
      end
    end

    default: begin
      next_state = IDLE;
    end
  endcase
end

assign rx_valid = (current_state == READ_DATA) ? 1'b1 : Done;


endmodule
