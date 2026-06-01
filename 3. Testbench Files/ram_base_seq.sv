`ifndef RAM_BASE_SEQ_SV
`define RAM_BASE_SEQ_SV

class Ram_base_seq extends Base_sequence;
  `uvm_object_utils(Ram_base_seq)
  
  bit test_done; // Flag to signal test completion for drain time

  function new(string name = "Ram_base_seq");
    super.new(name);
  endfunction

  // Helper task to abstract the repetitive UVM driver handshakes
  virtual task drive_tx(bit r_cs, bit r_we, logic [ADDR_WIDTH-1:0] r_addr, logic [DATA_WIDTH-1:0] r_din);
    seq_item = Input_item::type_id::create("seq_item");
    seq_item.c_cs.constraint_mode(0);
    seq_item.c_we.constraint_mode(0);
    
    wait_for_grant();
    if(seq_item.randomize() with {
      cs == r_cs;
      we == r_we;
      addr == r_addr;
      din == r_din;
    } == 0) begin
      `uvm_fatal(get_type_name(), $sformatf("Randomization Failed!"))
    end
    send_request(seq_item);
    wait_for_item_done();
  endtask

  // Initialize and shuffle arrays
  virtual task pre_body();
    addr_pool = new[DEPTH];
    data_pool = new[DEPTH];
    foreach (addr_pool[i]) addr_pool[i] = 4'(i);
    foreach (data_pool[i]) data_pool[i] = 4'(i);
    
    addr_pool.shuffle();
    data_pool.shuffle();
    test_done = 0;
  endtask
endclass
`endif // RAM_BASE_SEQ_SV