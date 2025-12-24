module tb_golden_wrapper_simple;
  // Inputs
  reg clk;
  reg rst_n;
  reg [7:0] data_out;
  reg tx_valid;
  reg SS_n;
  reg MOSI;

  // Outputs
  wire rx_valid;
  wire [9:0] deserialized_data;
  wire MISO;

  // Instantiate UUT
  golden_wrapper uut (
    .clk(clk),
    .rst_n(rst_n),
    .data_out(data_out),
    .tx_valid(tx_valid),
    .SS_n(SS_n),
    .MOSI(MOSI),
    .rx_valid(rx_valid),
    .deserialized_data(deserialized_data),
    .MISO(MISO)
  );

  // Clock generation
  always #5 clk = ~clk;

  initial begin
    // Initialize
    clk = 0;
    rst_n = 0;
    data_out = 0;
    tx_valid = 0;
    SS_n = 1;
    MOSI = 0;

    // Reset sequence
    #20 rst_n = 1;
    #10;

    // Test scenarios
    SS_n = 0;  // Select slave

    // Scenario 1: Master sends, slave receives
    $display("Test 1: Master -> Slave");
    send_mosi(2'b01, 8'hAA);
    #30;

    // Scenario 2: Slave sends, master receives
    $display("Test 2: Slave -> Master");
    send_serializer(8'h55);
    #30;

    // Scenario 3: Both directions
    $display("Test 3: Bidirectional");
    fork
      send_mosi(2'b10, 8'hF0);
      begin
        #40;
        send_serializer(8'h0F);
      end
    join

    #100;
    $finish;
  end

  task send_mosi;
    input [1:0] op;
    input [7:0] data;
    integer i;
    reg [9:0] packet;
    begin
      packet = {op, data};
      for (i = 0; i < 10; i = i + 1) begin
        MOSI = packet[9-i];
        #10;
      end
    end
  endtask

  task send_serializer;
    input [7:0] data;
    begin
      data_out = data;
      tx_valid = 1;
      #80;
      tx_valid = 0;
      #20;
    end
  endtask

  initial begin
    $dumpfile("golden_simple.vcd");
    $dumpvars(0, tb_golden_wrapper_simple);
    $monitor("Time=%0t SS_n=%b MOSI=%b MISO=%b RX_valid=%b Data=%h",
             $time, SS_n, MOSI, MISO, rx_valid, deserialized_data);
  end
endmodule
