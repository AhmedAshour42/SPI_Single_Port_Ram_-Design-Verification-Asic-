class driver extends uvm_driver #(sequence_item);

  `uvm_component_utils(driver)

  virtual slave_interface vif;
  sequence_item seq_item;

  // new func
  function new(string name = "driver", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual slave_interface)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NO_VIF", "Virtual interface not set for slave_interface")
    end
  endfunction

  // run phase
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    forever begin
      seq_item_port.get_next_item(seq_item);
      drive_transaction(seq_item);
      seq_item_port.item_done();
    end
  endtask

  task drive_transaction(sequence_item item);
    vif.rst_n <= item.rst_n;
    vif.SS_n <= item.SS_n;
    vif.MOSI <= item.MOSI;
    vif.tx_valid <= item.tx_valid;
    vif.data_out <= item.data_out;
 @(negedge vif.clk);
  endtask

endclass
