`ifndef RAM_SEQ_1_SV
`define RAM_SEQ_1_SV
class Basic_rw_seq extends Ram_base_seq;
  `uvm_object_utils(Basic_rw_seq)
  function new(string name = "Basic_rw_seq"); super.new(name); endfunction

  task body();
    // 1. Write to first address in pool
    drive_tx(.r_cs(1), .r_we(1), .r_addr(addr_pool[0]), .r_din(data_pool[0]));
    // 2. Disable CS
    drive_tx(.r_cs(0), .r_we(0), .r_addr(4'h0), .r_din(4'h0));
    // 3. Read back from the same address
    drive_tx(.r_cs(1), .r_we(0), .r_addr(addr_pool[0]), .r_din(4'h0));
    
    test_done = 1;
  endtask
endclass
`endif // RAM_SEQ_1_SV