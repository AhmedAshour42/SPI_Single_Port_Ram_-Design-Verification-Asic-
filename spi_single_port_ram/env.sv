class environment extends uvm_env;
    `uvm_component_utils(environment)
     virtual_sequencer v_seqr;
      agent agt;

    function new(string name = "environment", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        v_seqr = virtual_sequencer::type_id::create("v_seqr", this);
        agt = agent::type_id::create("agt", this);
     uvm_config_db #(uvm_active_passive_enum)::set(this, "agt", "is_active", UVM_ACTIVE);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
      v_seqr.seqr_A=agt.sequen;
    endfunction
endclass
