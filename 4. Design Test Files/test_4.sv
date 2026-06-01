`ifndef RAM_SEQ_4_SV
`define RAM_SEQ_4_SV
class Raw_seq extends Ram_base_seq;
  `uvm_object_utils(Raw_seq)
  function new(string name = "Raw_seq"); super.new(name); endfunction

  task body();
    for(int i = 0; i < loop/2; i++) begin
      // Write
      drive_tx(.r_cs(1), .r_we(1), .r_addr(addr_pool[i]), .r_din(data_pool[i]));
      // Immediate Read
      drive_tx(.r_cs(1), .r_we(0), .r_addr(addr_pool[i]), .r_din(4'h0));
    end
    test_done = 1;
  endtask
endclass
`endif // RAM_SEQ_4_SV