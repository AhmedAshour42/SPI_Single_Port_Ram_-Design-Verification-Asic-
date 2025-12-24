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

    spi_interface vif (clk);
    spi_slave_spR uut(.clk(clk), .rst_n(vif.rst_n), .MOSI(vif.MOSI), .SS_n(vif.SS_n), .MISO(vif.MISO));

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
        uvm_config_db #(virtual spi_interface)::set(null, "*", "vif", vif);
        run_test("test");
    end

endmodule

// End of top.sv
