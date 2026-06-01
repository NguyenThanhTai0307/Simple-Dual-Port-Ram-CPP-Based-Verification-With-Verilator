`ifndef RAM_SEQ_5_SV
`define RAM_SEQ_5_SV
class Unselected_seq extends Ram_base_seq;
  `uvm_object_utils(Unselected_seq)
  function new(string name = "Unselected_seq"); super.new(name); endfunction

  task body();
    for(int i = 0; i < loop; i++) begin
      // Drive inputs but keep CS = 0
      drive_tx(.r_cs(0), .r_we(i%2), .r_addr(addr_pool[i]), .r_din(data_pool[i]));
    end
    test_done = 1;
  endtask
endclass
`endif // RAM_SEQ_5_SV