// Start of top.sv

import uvm_pkg::*;
`include "interface.sv"
import packages ::*;
module top ();
    bit clk;

    initial begin
        clk = 0;
        forever begin
            #1;
            clk = ~clk;
        end
    end

    slave_interface vif (clk);
    golden_wrapper uut(.clk(clk), .rst_n(vif.rst_n), .data_out(vif.data_out), .tx_valid(vif.tx_valid), .SS_n(vif.SS_n), .MOSI(vif.MOSI), .MISO(vif.MISO), .rx_valid(vif.rx_valid), .deserialized_data(vif.deserialized_data));

    // ==============================================
    // FSDB DUMPING BLOCK - CRITICAL FOR VERDI DEBUG
    // ==============================================
    `ifdef FSDB
    initial begin
        $timeformat(-9, 2, "ns", 10); // Units, Precision, Suffix, Min Field Width
        $fsdbDumpfile("wave.fsdb");   // Specify the output waveform file
        $fsdbDumpvars(0, top);        // Dump ALL signals in the 'top' module hierarchy
        $fsdbDumpMDA(0, top);         // Dump any Memory Data Arrays (for your RAM)
        $fsdbDumpflush;               // Force an initial flush to the file
        `uvm_info("TOP", "FSDB Dumping Enabled", UVM_LOW)
    end
    `endif
    // ==============================================

    initial begin
        uvm_config_db #(virtual slave_interface)::set(null, "*", "vif", vif);
        run_test("test");
    end

endmodule

// End of top.sv
