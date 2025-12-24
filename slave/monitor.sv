class monitor extends uvm_monitor;
`uvm_component_utils(monitor)
  virtual slave_interface vif;
   uvm_analysis_port #(sequence_item) item_collect_port;
   sequence_item seq_item;

   // new func
   function new(string name = "monitor", uvm_component parent = null);
     super.new(name, parent);
     item_collect_port=new("item_collect_port",this);
   endfunction

// build phase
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
 seq_item = sequence_item::type_id::create("item");
      @(posedge vif.clk);
      seq_item.rst_n=vif.rst_n;
      seq_item.tx_valid=vif.tx_valid;
      seq_item.data_out=vif.data_out;
      seq_item.MOSI=vif.MOSI;
      seq_item.SS_n=vif.SS_n;
      seq_item.rx_valid=vif.rx_valid;
      seq_item.deserialized_data=vif.deserialized_data;
      seq_item.MISO=vif.MISO;
      item_collect_port.write(seq_item);
     end
   endtask

endclass //monitor extends uvm_monitor
