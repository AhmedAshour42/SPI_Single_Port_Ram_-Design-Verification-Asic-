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
  output reg [9:0] data_out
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
