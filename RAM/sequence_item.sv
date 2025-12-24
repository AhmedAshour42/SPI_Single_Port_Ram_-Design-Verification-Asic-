class sequence_item extends uvm_sequence_item;

  // Input signals
  rand bit        rst_n;
  rand bit [9:0]  din;
  rand bit        rx_valid;

  // Output signals
  rand bit [7:0]  data_out;
  rand bit        tx_valid;

  // UVM automation macros
  `uvm_object_utils_begin(sequence_item)
    `uvm_field_int(rst_n, UVM_ALL_ON)
    `uvm_field_int(din, UVM_ALL_ON)
    `uvm_field_int(rx_valid, UVM_ALL_ON)
    `uvm_field_int(data_out, UVM_ALL_ON)
    `uvm_field_int(tx_valid, UVM_ALL_ON)
  `uvm_object_utils_end

  // Constraints
  constraint rst_constr {
    rst_n dist {1 := 3, 0 := 97};
  }

  constraint rx_valid_constr {
    rx_valid dist {1 := 3, 0 := 97};
  }

  // Constructor
  function new(string name = "sequence_item");
    super.new(name);
  endfunction


  // Optional: Add convert2string for better debugging
  virtual function string convert2string();
    return $sformatf("rst_n=%b, din=0x%h, rx_valid=%b, data_out=0x%h, tx_valid=%b",
                     rst_n, din, rx_valid, data_out, tx_valid);
  endfunction

endclass
