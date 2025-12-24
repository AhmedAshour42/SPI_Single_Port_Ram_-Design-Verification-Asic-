
// first class for rst the operations of the ram
class Rst_Ram extends uvm_sequence #(sequence_item);
  `uvm_object_utils(Rst_Ram)


  function new(string name = "Rst_Ram");
    super.new(name);
  endfunction

  // Body task for the sequence
  task body();
    // Create a reset sequence item
    `uvm_do_with(req, {
      req.rst_n == 0;           // Assert reset (active low)
      req.rx_valid == 0;        // No valid transaction during reset
      req.din == 0;             // Drive din to 0 during reset
    })

  endtask

endclass

//  second class for the hold address in the ram
class Hold_Address extends uvm_sequence #(sequence_item);
  `uvm_object_utils(Hold_Address)

  function new(string name = "Hold_Address");
    super.new(name);
  endfunction

  // Body task for the sequence
  task body();
    // Create a reset sequence item
    `uvm_do_with(req, {
      req.rst_n == 1;           // Assert reset (active low)
      req.rx_valid == 1;        // No valid transaction during reset
      req.din[9:8] == 2'b00;
    })

  endtask

endclass

//  third class for write data in the ram
class Write_Data extends uvm_sequence #(sequence_item);
  `uvm_object_utils(Write_Data)

  function new(string name = "Write_Data");
    super.new(name);
  endfunction

  // Body task for the sequence
  task body();
    // Create a reset sequence item
    `uvm_do_with(req, {
      req.rst_n == 1;           // Assert reset (active low)
      req.rx_valid == 1;        // No valid transaction during reset
      req.din[9:8] == 2'b01;
    })

  endtask

endclass

// fourth class for address read in the ram
class Read_Address extends uvm_sequence #(sequence_item);
  `uvm_object_utils(Read_Address)

  function new(string name = "Read_Address");
    super.new(name);
  endfunction

  // Body task for the sequence
  task body();
    // Create a reset sequence item
    `uvm_do_with(req, {
      req.rst_n == 1;           // Assert reset (active low)
      req.rx_valid == 1;        // No valid transaction during reset
      req.din[9:8] == 2'b10;
    })

  endtask

endclass

 // fifth class for data read in the ram
class Read_Data extends uvm_sequence #(sequence_item);
  `uvm_object_utils(Read_Data)

  function new(string name = "Read_Data");
    super.new(name);
  endfunction

  // Body task for the sequence
  task body();
    // Create a reset sequence item
    `uvm_do_with(req, {
      req.rst_n == 1;           // Assert reset (active low)
      req.rx_valid == 1;        // No valid transaction during reset
      req.din[9:8] == 2'b11;
    })

  endtask

endclass

class random_sequence extends uvm_sequence #(sequence_item);
  `uvm_object_utils(random_sequence)

  function new(string name = "random_sequence");
    super.new(name);
  endfunction

  task body();
    `uvm_info(get_type_name(), "random_seq: Inside Body", UVM_LOW);
    `uvm_do(req);
  endtask
endclass



                                    ///* virtula sequence */
class virtual_sequence extends uvm_sequence #(sequence_item);

  `uvm_object_utils(virtual_sequence)
   `uvm_declare_p_sequencer(virtual_sequencer)

  Rst_Ram rst_ram;
  Hold_Address hold_address;
  Write_Data write_data;
  Read_Address read_address;
  Read_Data read_data;
  random_sequence Aseq;
  sequencer seqr_A;

  function new(string name = "virtual_sequence");
    super.new(name);
  endfunction

  task body();
    `uvm_info(get_type_name(), "virtual_seq: Inside Body", UVM_LOW);

    rst_ram = Rst_Ram::type_id::create("rst_ram");
    hold_address = Hold_Address::type_id::create("hold_address");
    write_data = Write_Data::type_id::create("write_data");
    read_address = Read_Address::type_id::create("read_address");
    read_data = Read_Data::type_id::create("read_data");
    Aseq = random_sequence::type_id::create("Aseq");

  `uvm_info(get_type_name(), "virtual_seq: Starting Sequencer", UVM_LOW);
  rst_ram.start(p_sequencer.seqr_A);

    #20;
    // firstilly we want to fill the ram by address and data

    repeat(256) begin
      hold_address.start(p_sequencer.seqr_A);
    #2;
      write_data.start(p_sequencer.seqr_A);
      #2;
    end
// now we want to read the address and data
    repeat(256) begin
      read_address.start(p_sequencer.seqr_A);
      #2;
      read_data.start(p_sequencer.seqr_A);
      #2;
    end

    // random operations
    repeat(30)

    begin
      Aseq.start(p_sequencer.seqr_A);
      #2;
    end
  endtask



endclass
