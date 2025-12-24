module tb_DEserializer;
  // Inputs
  reg clk;
  reg rst_n;
  reg MOSI;
  reg SS_n;

  // Outputs
  wire enable_Idle;
  wire enable_hold_address;
  wire enable_write_data;
  wire enable_read_address;
  wire enable_read_data;
  wire Done;
  wire [9:0] data_out;

  // Instantiate the Unit Under Test (UUT)
  DEserializer uut (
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

  // Clock generation
  always #5 clk = ~clk;

  // Task to send serial data
  task send_data;
    input [1:0] opcode;
    input [7:0] data;
    reg [9:0] full_data;
    integer i;
    begin
      full_data = {opcode, data};
      $display("Sending data: Opcode=%2b, Data=%8b, Full=%10b", opcode, data, full_data);

      for (i = 0; i < 10; i = i + 1) begin
        MOSI = full_data[9-i];  // Send MSB first
        #10;  // Wait for one clock cycle
      end
    end
  endtask

  // Monitor to display signals
  initial begin
    $monitor("Time=%0t, SS_n=%b, MOSI=%b, Counter=%d, Data_out=%10b, Done=%b, Enables=[I:%b HA:%b WD:%b RA:%b RD:%b]",
             $time, SS_n, MOSI, uut.counter, data_out, Done,
             enable_Idle, enable_hold_address, enable_write_data, enable_read_address, enable_read_data);
  end

  // Test cases
  initial begin
    // Initialize inputs
    clk = 0;
    rst_n = 0;
    MOSI = 0;
    SS_n = 1;

    $display("Starting Testbench...");

    // Test 1: Reset test
    $display("\n=== Test 1: Reset Test ===");
    #10;
    rst_n = 1;
    #20;

    // Test 2: Slave not selected (SS_n high)
    $display("\n=== Test 2: Slave Not Selected Test ===");
    SS_n = 1;
    MOSI = 1;
    #50;

    // Test 3: Hold Address operation (opcode 00)
    $display("\n=== Test 3: Hold Address Operation (00) ===");
    SS_n = 0;
    send_data(2'b00, 8'b10101010);
    #30;

    // Test 4: Write Data operation (opcode 01)
    $display("\n=== Test 4: Write Data Operation (01) ===");
    send_data(2'b01, 8'b11001100);
    #30;

    // Test 5: Read Address operation (opcode 10)
    $display("\n=== Test 5: Read Address Operation (10) ===");
    send_data(2'b10, 8'b11110000);
    #30;

    // Test 6: Read Data operation (opcode 11)
    $display("\n=== Test 6: Read Data Operation (11) ===");
    send_data(2'b11, 8'b01010101);
    #30;

    // Test 7: Multiple transmissions
    $display("\n=== Test 7: Multiple Transmissions ===");
    send_data(2'b00, 8'b11111111);
    #20;
    send_data(2'b01, 8'b00000000);
    #20;
    send_data(2'b10, 8'b10100101);

    // Test 8: Interrupt with SS_n
    $display("\n=== Test 8: SS_n Interrupt Test ===");
    #10;
    SS_n = 1;  // Interrupt transmission
    #30;
    SS_n = 0;
    send_data(2'b11, 8'b11001111);

    // Test 9: Reset during operation
    $display("\n=== Test 9: Reset During Operation ===");
    #10;
    rst_n = 0;
    #20;
    rst_n = 1;
    send_data(2'b01, 8'b00110011);

    #100;
    $display("\n=== All Tests Completed ===");
    $finish;
  end

  // Waveform dump
  initial begin
    $dumpfile("DEserializer.vcd");
    $dumpvars(0, tb_DEserializer);
  end

endmodule
