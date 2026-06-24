// ============================================================
// mult_env.sv - 环境（封装agent + scoreboard）
// ============================================================
class mult_env extends uvm_env;

    `uvm_component_utils(mult_env)

    mult_agent      agt;
    mult_scoreboard scb;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        agt = mult_agent::type_id::create("agt", this);
        scb = mult_scoreboard::type_id::create("scb", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        // monitor的分析端口连到scoreboard
        agt.mon.ap.connect(scb.imp);
    endfunction

endclass
