class test extends uvm_test;
    `uvm_component_utils(test)

    // Environment
    environment env;
virtual_sequence virtual_seq;
    // Virtual interface
    virtual slave_interface vif;  // Declare vif

    // Constructor
    function new(string name = "test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Build Phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = environment::type_id::create("env", this);
        // Get virtual interface
        if (!uvm_config_db#(virtual slave_interface)::get(this, "", "vif", vif)) begin
            `uvm_fatal("NO_VIF", "Virtual interface not set for test")
        end

        // Pass interface to environment/agent
        uvm_config_db#(virtual slave_interface)::set(this, "env.agt", "vif", vif);
    endfunction

    // Run Phase
    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        phase.raise_objection(this, "Starting test");
        virtual_seq = virtual_sequence::type_id::create("virtual_seq", this);

        virtual_seq.start(env.v_seqr);

        phase.drop_objection(this, "Test completed");
    endtask
endclass
