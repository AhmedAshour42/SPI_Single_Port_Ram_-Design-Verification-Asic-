class agent extends uvm_agent;
`uvm_component_utils(agent)

sequencer sequen;
driver driv;
monitor mon;

function new(string name = "agent", uvm_component parent = null);
super.new(name, parent);
endfunction
function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // Create components based on agent activity
        if (get_is_active() == UVM_ACTIVE) begin
            sequen = sequencer::type_id::create("sequencer", this);
            driv = driver::type_id::create("driver", this);
        end
        mon = monitor::type_id::create("monitor", this);

endfunction
  // Connect Phase
    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        if (get_is_active() == UVM_ACTIVE) begin
            driv.seq_item_port.connect(sequen.seq_item_export);
        end
    endfunction
endclass //agent extends uvm_component
