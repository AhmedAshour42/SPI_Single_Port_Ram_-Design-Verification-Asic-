// ========================================== RST SEQUENCE ==========================================
// Drives reset low and keeps SS_n high (slave not selected)
class RST_seq extends uvm_sequence #(sequence_item);
  `uvm_object_utils(RST_seq)

  function new(string name = "RST_seq");
    super.new(name);
  endfunction

  task body();
    // Drive reset low
    `uvm_do_with(req, {
      req.rst_n == 1'b0;
      req.MOSI  == 1'b0;
      req.SS_n  == 1'b1;  // keep slave deselected during reset
    })
  endtask
endclass


// ========================================== IDLE SEQUENCE ==========================================
// Keeps slave in idle mode (SS_n == 1, reset released)
class IDLE_seq extends uvm_sequence #(sequence_item);
  `uvm_object_utils(IDLE_seq)

  function new(string name = "IDLE_seq");
    super.new(name);
  endfunction

  task body();
    // Idle == reset high, MOSI idle, SS_n high
    `uvm_do_with(req, {
      req.rst_n == 1'b1;
      req.MOSI  == 1'b0;
      req.SS_n  == 1'b1;
    })
  endtask
endclass


// ========================================== HOLD ADDRESS SEQUENCE ==========================================
// Sends opcode "00" followed by an 8-bit address.
// Address is generated as randc to cover all 256 locations.
class hold_address extends uvm_sequence #(sequence_item);
  `uvm_object_utils(hold_address)

  randc bit [7:0] addr;  // random-cyclic address

  function new(string name = "hold_address");
    super.new(name);
  endfunction

  task body();
    // Generate new address (cycles through 0..255 before repeating)
    if (!randomize()) `uvm_error("RAND", "Randomization failed in hold_address")

    // Send opcode bits "00"
    `uvm_do_with(req, { req.rst_n==1'b1; req.MOSI==1'b0; req.SS_n==1'b0; })
    `uvm_do_with(req, { req.rst_n==1'b1; req.MOSI==1'b0; req.SS_n==1'b0; })

    // Send address bits MSB → LSB
    for (int bit_idx = 7; bit_idx >= 0; bit_idx--) begin
      `uvm_do_with(req, {
        req.rst_n       == 1'b1;
        req.SS_n        == 1'b0;
        req.Ram_address == addr;
        req.MOSI        == addr[bit_idx];
      })
    end
  endtask
endclass


// ========================================== WRITE DATA SEQUENCE ==========================================
// Sends opcode "01" followed by 8-bit data.
// Data is randomized each call.
class write_data extends uvm_sequence #(sequence_item);
  `uvm_object_utils(write_data)

  rand bit [7:0] data;

  function new(string name = "write_data");
    super.new(name);
  endfunction

  task body();
    // Randomize data to write
    if (!randomize()) `uvm_error("RAND", "Randomization failed in write_data")

    // Send opcode bits "01"
    `uvm_do_with(req, { req.rst_n==1'b1; req.MOSI==1'b0; req.SS_n==1'b0; })
    `uvm_do_with(req, { req.rst_n==1'b1; req.MOSI==1'b1; req.SS_n==1'b0; })

    // Send data bits MSB → LSB
    for (int bit_idx = 7; bit_idx >= 0; bit_idx--) begin
      `uvm_do_with(req, {
        req.rst_n    == 1'b1;
        req.SS_n     == 1'b0;
        req.Ram_data == data;
        req.MOSI     == data[bit_idx];
      })
    end
  endtask
endclass


// ========================================== READ ADDRESS SEQUENCE ==========================================
// Sends opcode "10" followed by an 8-bit address.
// Address is generated as randc to ensure coverage.
class read_address extends uvm_sequence #(sequence_item);
  `uvm_object_utils(read_address)

  randc bit [7:0] addr;  // random-cyclic address

  function new(string name = "read_address");
    super.new(name);
  endfunction

  task body();
    // Randomize address (cycle through 0..255)
    if (!randomize()) `uvm_error("RAND", "Randomization failed in read_address")

    // Send opcode bits "10"
    `uvm_do_with(req, { req.rst_n==1'b1; req.MOSI==1'b1; req.SS_n==1'b0; })
    `uvm_do_with(req, { req.rst_n==1'b1; req.MOSI==1'b0; req.SS_n==1'b0; })

    // Send address bits MSB → LSB
    for (int bit_idx = 7; bit_idx >= 0; bit_idx--) begin
      `uvm_do_with(req, {
        req.rst_n       == 1'b1;
        req.SS_n        == 1'b0;
        req.Ram_address == addr;
        req.MOSI        == addr[bit_idx];
      })
    end
  endtask
endclass


// ========================================== READ DATA SEQUENCE ==========================================
// Sends opcode "11". Slave responds with data on MISO.
// Monitor/driver should capture it.
class read_data extends uvm_sequence #(sequence_item);
  `uvm_object_utils(read_data)

  function new(string name = "read_data");
    super.new(name);
  endfunction

  task body();
    // Send opcode bits "11"
    `uvm_do_with(req, { req.rst_n==1'b1; req.MOSI==1'b1; req.SS_n==1'b0; })
    `uvm_do_with(req, { req.rst_n==1'b1; req.MOSI==1'b1; req.SS_n==1'b0; })
    // Data will come back from slave (captured by monitor)
    // here we want to wait about 8 clk cycle
    for (int bit_idx = 7; bit_idx >= 0; bit_idx--) begin
      `uvm_do_with(req, {
        req.rst_n       == 1'b1;
        req.SS_n        == 1'b0;
      })
    end

  endtask
endclass


// ========================================== VIRTUAL SEQUENCE ==========================================
// Coordinates all sequences: reset → full write → random reads
class virtual_sequence extends uvm_sequence #(sequence_item);
  `uvm_object_utils(virtual_sequence)
  `uvm_declare_p_sequencer(virtual_sequencer)

  function new(string name = "virtual_sequence");
    super.new(name);
  endfunction

  RST_seq        rst_seq;
  hold_address   hold_addr_seq;
  write_data     write_data_seq;
  read_address   read_addr_seq;
  read_data      read_data_seq;
  IDLE_seq       idle_seq;

  task body();
    // ====== Create child sequences ======
    rst_seq       = RST_seq::type_id::create("rst_seq");
    hold_addr_seq =hold_address::type_id::create("hold_addr_seq");
    write_data_seq= write_data::type_id::create("write_data_seq");
    read_addr_seq = read_address::type_id::create("read_addr_seq");
    read_data_seq = read_data::type_id::create("read_data_seq");
    idle_seq      = IDLE_seq::type_id::create("idle_seq");

    // ====== Reset phase ======
    rst_seq.start(p_sequencer.seqr_A);
    #20;
    idle_seq.start(p_sequencer.seqr_A);
    // ====== Write to all 256 memory locations ======
    for (int i = 0; i < 256; i++) begin
      hold_addr_seq.start(p_sequencer.seqr_A);   // generate new address
      idle_seq.start(p_sequencer.seqr_A);
      write_data_seq.start(p_sequencer.seqr_A);  // write data to that address
      idle_seq.start(p_sequencer.seqr_A);

    end

    // ====== Perform subset of reads back ======
    repeat(50) begin
      read_addr_seq.start(p_sequencer.seqr_A);   // pick random address
      idle_seq.start(p_sequencer.seqr_A);
      read_data_seq.start(p_sequencer.seqr_A);   // read back
      idle_seq.start(p_sequencer.seqr_A);
      #14;
    end
  endtask
endclass
