class monitor extends uvm_monitor;
    // Factory
    `uvm_component_utils(monitor)

    // Virtual interface and analysis port
    virtual Ram_interface vif;
    uvm_analysis_port #(sequence_item) item_collect_port;

    // Constructor
    function new(string name = "monitor", uvm_component parent = null);
        super.new(name, parent);
        item_collect_port = new("item_collect_port", this);
    endfunction

    // Build Phase - Get configuration
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual Ram_interface)::get(this, "", "vif", vif)) begin
            `uvm_fatal("NO_VIF", "Virtual interface not set for monitor")
        end
    endfunction

    // Run Phase - Fork write and read monitoring tasks
    task run_phase(uvm_phase phase);
    forever begin
      sequence_item item;
        forever begin
            item = sequence_item::type_id::create("item");
            @(negedge vif.clk);
            item.rst_n=vif.rst_n;
            item.din=vif.din;
            item.rx_valid=vif.rx_valid;
            item.data_out=vif.data_out;
            item.tx_valid=vif.tx_valid;

            item_collect_port.write(item);

        end
    end
    endtask
    endclass


