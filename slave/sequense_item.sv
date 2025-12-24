class sequence_item extends uvm_sequence_item;

  // Input signals to DUT (randomizable)
  rand bit rst_n;
  rand bit SS_n;
  rand bit MOSI;
  rand bit [7:0] data_out;
  rand bit tx_valid;

  // Output signals from DUT (not randomizable)
  bit rx_valid;
  bit [9:0] deserialized_data;
  bit MISO;

  `uvm_object_utils_begin(sequence_item)
    `uvm_field_int(rst_n, UVM_ALL_ON)
    `uvm_field_int(SS_n, UVM_ALL_ON)
    `uvm_field_int(MOSI, UVM_ALL_ON)
    `uvm_field_int(data_out, UVM_ALL_ON)
    `uvm_field_int(tx_valid, UVM_ALL_ON)
    `uvm_field_int(rx_valid, UVM_ALL_ON)
    `uvm_field_int(deserialized_data, UVM_ALL_ON)
    `uvm_field_int(MISO, UVM_ALL_ON)

  `uvm_object_utils_end

// constraints
// 1. rst_constraint
constraint rst_con{
  rst_n dist{1'b1:=95,1'b0:=5};
}

//2 ss_n constraint
constraint ss_n_con{
  SS_n dist{1'b0:=95,1'b1:=5};
}

// constraint on tx_valid
constraint tx_valid_con{
  tx_valid dist{1'b1:=95,1'b0:=5};
}




  function new(string name = "sequence_item");
    super.new(name);
  endfunction




endclass
