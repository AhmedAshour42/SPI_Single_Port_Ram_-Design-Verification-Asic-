
class sequence_item extends uvm_sequence_item;

  // === Randomizable fields ===
  rand bit        rst_n;
  rand bit        MOSI;
  rand bit        SS_n;
  randc bit [7:0] Ram_address;  // random cyclic to hit all addresses
  rand  bit [7:0] Ram_data;     // random data payload
  // outputs
  bit MISO;

  // === Constructor ===
  function new(string name = "sequence_item");
    super.new(name);
  endfunction

  // === UVM macros ===
  `uvm_object_utils_begin(sequence_item)
    `uvm_field_int(rst_n,      UVM_ALL_ON)
    `uvm_field_int(MOSI,       UVM_ALL_ON)
    `uvm_field_int(SS_n,       UVM_ALL_ON)
    `uvm_field_int(Ram_address,UVM_ALL_ON)
    `uvm_field_int(Ram_data,   UVM_ALL_ON)
    `uvm_field_int(MISO,       UVM_ALL_ON)
  `uvm_object_utils_end

  // === Constraints ===
  // Reset is usually deasserted (1), occasionally asserted (0)
  constraint rst_con {
    rst_n dist {1'b1 := 95, 1'b0 := 5};
  }

  // SS_n is active low: usually high (not selected), occasionally low (selected)
  constraint ss_con {
    SS_n dist {1'b0 := 95, 1'b1 := 5};
  }

  // === Debug helper ===
  function string convert2string();
    return $sformatf("sequence_item: rst_n=%0b MOSI=%0b SS_n=%0b addr=0x%0h data=0x%0h",
                     rst_n, MOSI, SS_n, Ram_address, Ram_data);
  endfunction

endclass : sequence_item

