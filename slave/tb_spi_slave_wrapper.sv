module tb_spi_slave_wrapper;
  reg clk, rst_n, MOSI, SS_n;
  wire rx_valid;
  wire [9:0] data_out;

  // Instantiate the wrapper
  spi_slave_wrapper uut (
    .clk(clk),
    .rst_n(rst_n),
    .MOSI(MOSI),
    .SS_n(SS_n),
    .rx_valid(rx_valid),
    .data_out(data_out)
  );

  // Clock generation
  always #5 clk = ~clk;

  // Test sequence
  initial begin
    // Initialize
    clk = 0;
    rst_n = 0;
    MOSI = 0;
    SS_n = 1;

    // Release reset
    #20 rst_n = 1;

    // Test 1: Send hold address operation (opcode 00)
    $display("\n=== Test 1: Hold Address Operation ===");
    SS_n = 0;  // Select slave
    send_data(2'b00, 8'b10101010);
    SS_n = 1;  // Deselect slave
    #30;

    // Test 2: Send write data operation (opcode 01)
    $display("\n=== Test 2: Write Data Operation ===");
    SS_n = 0;
    send_data(2'b01, 8'b11001100);
    SS_n = 1;
    #30;

    // Test 3: Send read address operation (opcode 10)
    $display("\n=== Test 3: Read Address Operation ===");
    SS_n = 0;
    send_data(2'b10, 8'b11110000);
    SS_n = 1;
    #30;

    // Test 4: Send read data operation (opcode 11)
    $display("\n=== Test 4: Read Data Operation ===");
    SS_n = 0;
    send_data(2'b11, 8'b01010101);
    SS_n = 1;
    #30;

    #100;
    $display("\n=== All Tests Completed ===");
    $finish;
  end

  // Task to send serial data
  task send_data;
    input [1:0] opcode;
    input [7:0] data;
    reg [9:0] full_data;
    integer i;
    begin
      full_data = {opcode, data};
      $display("Sending: Opcode=%2b, Data=%8b", opcode, data);

      for (i = 0; i < 10; i = i + 1) begin
        MOSI = full_data[9-i];  // Send MSB first
        #10;
      end
    end
  endtask

  // Monitor
  initial begin
    $monitor("Time=%0t, SS_n=%b, MOSI=%b, rx_valid=%b, data_out=%10b",
             $time, SS_n, MOSI, rx_valid, data_out);
  end

  // Waveform dump
  initial begin
    $dumpfile("spi_slave_wrapper.vcd");
    $dumpvars(0, tb_spi_slave_wrapper);
  end

endmodule
