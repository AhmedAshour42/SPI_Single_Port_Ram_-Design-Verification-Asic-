class Rst_seq extends uvm_sequence #(sequence_item);

// factory
`uvm_object_utils(Rst_seq)

// new func
function new(string name = "Rst_seq");
  super.new(name);
  endfunction


task body ();

// crate using constraint
`uvm_do_with(req, {
  req.rst_n == 0;
  req.tx_valid == 0;
  req.MOSI == 1'b0;
  req.data_out == 8'h00;
  req.SS_n==1'b1;
});

endtask

endclass

class No_trans extends uvm_sequence #(sequence_item);

// factory
`uvm_object_utils(No_trans)

// new func
function new(string name = "No_trans");
  super.new(name);
  endfunction


task body ();

// crate using constraint
`uvm_do_with(req, {
  req.rst_n == 1;           // Assert reset (active low)
  req.tx_valid == 0;        // No valid data
  req.MOSI == 1'b0;         // No valid data
  req.data_out == 8'h00;    // No valid data
  req.SS_n==1'b1;
});
endtask
endclass

// mosi sending data
class Master_data extends uvm_sequence #(sequence_item);
  `uvm_object_utils(Master_data)

  function new(string name = "Master_data");
    super.new(name);
  endfunction
// body task
task body();
repeat (10)
 begin
  `uvm_do_with(req, {
    req.rst_n == 1;           // Assert reset (active low)
    req.tx_valid == 0;        // No valid data
    req.SS_n==1'b0;
  });
end
endtask
endclass

// recieve Data serialized

class Recieve_Data extends uvm_sequence #(sequence_item);
  `uvm_object_utils(Recieve_Data)

  function new(string name = "Recieve_Data");
    super.new(name);
  endfunction
  sequence_item seq;

 task body();

  logic [7:0] seaved_data;

  // we wnat to save sending dATA to ensure serializing operations
    `uvm_do_with(req, {
      req.rst_n == 1;
      req.tx_valid == 1;
      req.SS_n==1'b0;
    });
  seaved_data = req.data_out;

// here we will wait untill serialzing op done
repeat (7) begin
  `uvm_do_with(req, {
    req.rst_n == 1;
    req.tx_valid == 1;
    req.SS_n==1'b0;
    req.data_out == seaved_data;  // saving the prev
  });
end

 endtask
endclass

class Both_Data extends uvm_sequence #(sequence_item);
  `uvm_object_utils(Both_Data)

  function new(string name = "Both_Data");
    super.new(name);
  endfunction

  task body();
    fork
      begin
        Master_data mseq;
        mseq = Master_data::type_id::create("mseq");
        mseq.start(m_sequencer);   // Run Master_data sequence
      end

      begin
        Recieve_Data rseq;
        rseq = Recieve_Data::type_id::create("rseq");
        rseq.start(m_sequencer);   // Run Recieve_Data sequence
      end
    join
  endtask
endclass

class virtual_sequence extends uvm_sequence #(sequence_item);
  `uvm_object_utils(virtual_sequence)
     `uvm_declare_p_sequencer(virtual_sequencer)
  function new(string name = "virtual_sequence");
    super.new(name);
  endfunction

Rst_seq rst_seq;
No_trans no_trans;
Master_data master_data;
Recieve_Data recieve_data;
Both_Data both_data;
sequencer seqr_A;

task body ();


rst_seq=Rst_seq::type_id::create("Rst_seq");
no_trans=No_trans::type_id::create("No_trans");
master_data=Master_data::type_id::create("Master_data");
recieve_data=Recieve_Data::type_id::create("Recieve_Data");
both_data=Both_Data::type_id::create("Both_Data");


// start of sending Sequencs

//1 rst seq
rst_seq.start(p_sequencer.seqr_A);
#20
//2 no_trans seq
no_trans.start(p_sequencer.seqr_A);
#20
//3 master_data seq
repeat(5) begin
master_data.start(p_sequencer.seqr_A);
no_trans.start(p_sequencer.seqr_A);
end

//4 recieve_data seq
repeat(6) begin
recieve_data.start(p_sequencer.seqr_A);
end

// 5 both_data seq
both_data.start(p_sequencer.seqr_A);
endtask

endclass
