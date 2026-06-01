`ifndef RAM_SEQ_6_SV
`define RAM_SEQ_6_SV
class Random_stress_seq extends Ram_base_seq;
  `uvm_object_utils(Random_stress_seq)
  function new(string name = "Random_stress_seq"); super.new(name); endfunction

  // Override drive_tx to allow pure randomization for this specific sequence
  task body();
    for(int i = 0; i < loop * 20; i++) begin
      seq_item = Input_item::type_id::create("seq_item");
      wait_for_grant();
      assert(seq_item.randomize()); 
      send_request(seq_item); 
      wait_for_item_done();
    end
    test_done = 1;
  endtask
endclass
`endif // RAM_SEQ_6_SV