class driver extends uvm_driver #(sequence_item);

  `uvm_component_utils(driver)

  sequence_item seq_item;
  virtual Ram_interface vif;

  function new(string name = "driver", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    if (!uvm_config_db#(virtual Ram_interface)::get(this, "", "vif", vif)) begin
      `uvm_fatal("NO_VIF", "Virtual interface not set for Ram_interface")
    end
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      seq_item_port.get_next_item(seq_item);

      drive_transaction(seq_item);

      seq_item_port.item_done();
    end
  endtask

  task drive_transaction(sequence_item seq_item);
    // Drive input signals

    vif.din      <= seq_item.din;
    vif.rst_n    <= seq_item.rst_n;
    vif.rx_valid <= seq_item.rx_valid;

    // Wait for clock edge
    @(posedge vif.clk);

    // Capture output signals
    seq_item.data_out = vif.data_out;
    seq_item.tx_valid = vif.tx_valid;
  endtask

endclass
