`ifndef TESTS_SV
`define TESTS_SV

// ============================================================================
// 1. Basic Read/Write Test
// ============================================================================
class Basic_rw_test extends Base_test;
  `uvm_component_utils(Basic_rw_test)
  
  function new(string name = "Basic_rw_test", uvm_component parent = null); 
    super.new(name, parent); 
  endfunction

  task run_phase(uvm_phase phase);
    Basic_rw_seq seq = Basic_rw_seq::type_id::create("seq");
    
    phase.raise_objection(this);
    
    // Enable monitors prior to driving traffic
    env.in_agt.mon.sample_enable = 1;
    env.out_agt.mon.sample_enable = 1;

    seq.start(env.in_agt.seqr);
    
    // Wait for completion flag, then allow drain time for final transactions
    if(seq.test_done == 1) repeat (5) @ (env.out_agt.mon.m_vif.cb);
    
    // Disable monitors safely before reporting
    env.in_agt.mon.sample_enable = 0;
    env.out_agt.mon.sample_enable = 0;
    
    env.fcov.report_data();
    phase.drop_objection(this);
  endtask
endclass

// ============================================================================
// 2. Memory Fill & Dump Test
// ============================================================================
class Fill_dump_test extends Base_test;
  `uvm_component_utils(Fill_dump_test)
  
  function new(string name = "Fill_dump_test", uvm_component parent = null); 
    super.new(name, parent); 
  endfunction

  task run_phase(uvm_phase phase);
    Fill_dump_seq seq = Fill_dump_seq::type_id::create("seq");
    
    phase.raise_objection(this);
    
    env.in_agt.mon.sample_enable = 1;
    env.out_agt.mon.sample_enable = 1;

    seq.start(env.in_agt.seqr);
    
    if(seq.test_done == 1) repeat (5) @ (env.out_agt.mon.m_vif.cb);
    
    env.in_agt.mon.sample_enable = 0;
    env.out_agt.mon.sample_enable = 0;
    
    env.fcov.report_data();
    phase.drop_objection(this);
  endtask
endclass

// ============================================================================
// 3. Back-to-Back Writes Test
// ============================================================================
class B2b_write_test extends Base_test;
  `uvm_component_utils(B2b_write_test)
  
  function new(string name = "B2b_write_test", uvm_component parent = null); 
    super.new(name, parent); 
  endfunction

  task run_phase(uvm_phase phase);
    B2b_write_seq seq = B2b_write_seq::type_id::create("seq");
    
    phase.raise_objection(this);
    
    env.in_agt.mon.sample_enable = 1;
    env.out_agt.mon.sample_enable = 1;

    seq.start(env.in_agt.seqr);
    
    if(seq.test_done == 1) repeat (5) @ (env.out_agt.mon.m_vif.cb);
    
    env.in_agt.mon.sample_enable = 0;
    env.out_agt.mon.sample_enable = 0;
    
    env.fcov.report_data();
    phase.drop_objection(this);
  endtask
endclass

// ============================================================================
// 4. Read-After-Write (RAW) Test
// ============================================================================
class Raw_test extends Base_test;
  `uvm_component_utils(Raw_test)
  
  function new(string name = "Raw_test", uvm_component parent = null); 
    super.new(name, parent); 
  endfunction

  task run_phase(uvm_phase phase);
    Raw_seq seq = Raw_seq::type_id::create("seq");
    
    phase.raise_objection(this);
    
    env.in_agt.mon.sample_enable = 1;
    env.out_agt.mon.sample_enable = 1;

    seq.start(env.in_agt.seqr);
    
    if(seq.test_done == 1) repeat (5) @ (env.out_agt.mon.m_vif.cb);
    
    env.in_agt.mon.sample_enable = 0;
    env.out_agt.mon.sample_enable = 0;
    
    env.fcov.report_data();
    phase.drop_objection(this);
  endtask
endclass

// ============================================================================
// 5. Unselected Operations Test
// ============================================================================
class Unselected_test extends Base_test;
  `uvm_component_utils(Unselected_test)
  
  function new(string name = "Unselected_test", uvm_component parent = null); 
    super.new(name, parent); 
  endfunction

  task run_phase(uvm_phase phase);
    Unselected_seq seq = Unselected_seq::type_id::create("seq");
    
    phase.raise_objection(this);
    
    env.in_agt.mon.sample_enable = 1;
    env.out_agt.mon.sample_enable = 1;

    seq.start(env.in_agt.seqr);
    
    if(seq.test_done == 1) repeat (5) @ (env.out_agt.mon.m_vif.cb);
    
    env.in_agt.mon.sample_enable = 0;
    env.out_agt.mon.sample_enable = 0;
    
    env.fcov.report_data();
    phase.drop_objection(this);
  endtask
endclass

// ============================================================================
// 6. Randomized Stress Test
// ============================================================================
class Random_stress_test extends Base_test;
  `uvm_component_utils(Random_stress_test)
  
  function new(string name = "Random_stress_test", uvm_component parent = null); 
    super.new(name, parent); 
  endfunction

  task run_phase(uvm_phase phase);
    Random_stress_seq seq = Random_stress_seq::type_id::create("seq");
    
    phase.raise_objection(this);
    
    env.in_agt.mon.sample_enable = 1;
    env.out_agt.mon.sample_enable = 1;

    seq.start(env.in_agt.seqr);
    
    if(seq.test_done == 1) repeat (5) @ (env.out_agt.mon.m_vif.cb);
    
    env.in_agt.mon.sample_enable = 0;
    env.out_agt.mon.sample_enable = 0;
    
    env.fcov.report_data();
    phase.drop_objection(this);
  endtask
endclass

`endif // TESTS_SV