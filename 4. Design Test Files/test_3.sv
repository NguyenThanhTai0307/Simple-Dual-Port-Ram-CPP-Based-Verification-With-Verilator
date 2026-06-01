`ifndef RAM_SEQ_3_SV
`define RAM_SEQ_3_SV
class B2b_write_seq extends Ram_base_seq;
  `uvm_object_utils(B2b_write_seq)
  function new(string name = "B2b_write_seq"); super.new(name); endfunction

  task body();
    for(int i = 0; i < loop; i++) begin
      drive_tx(.r_cs(1), .r_we(1), .r_addr(addr_pool[i]), .r_din(data_pool[i]));
    end
    test_done = 1;
  endtask
endclass
`endif // RAM_SEQ_3_SV