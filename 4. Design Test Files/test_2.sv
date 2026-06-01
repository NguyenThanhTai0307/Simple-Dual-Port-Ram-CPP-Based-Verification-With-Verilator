`ifndef RAM_SEQ_2_SV
`define RAM_SEQ_2_SV
class Fill_dump_seq extends Ram_base_seq;
  `uvm_object_utils(Fill_dump_seq)
  function new(string name = "Fill_dump_seq"); super.new(name); endfunction

  task body();
    // 1. Fill phase (Writes)
    for(int i = 0; i < DEPTH; i++) begin
      drive_tx(.r_cs(1), .r_we(1), .r_addr(addr_pool[i]), .r_din(data_pool[i]));
    end
    // 2. Dump phase (Reads)
    for(int i = 0; i < DEPTH; i++) begin
      drive_tx(.r_cs(1), .r_we(0), .r_addr(addr_pool[i]), .r_din(4'h0));
    end
    
    test_done = 1;
  endtask
endclass
`endif // RAM_SEQ_2_SV