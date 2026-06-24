// ============================================================
// mult_test.sv - 测试用例
// ============================================================
class mult_test extends uvm_test;

    `uvm_component_utils(mult_test)

    mult_env env;

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = mult_env::type_id::create("env", this);
    endfunction

    task run_phase(uvm_phase phase);
        mult_sequence seq;
        phase.raise_objection(this);

        seq = mult_sequence::type_id::create("seq");
        seq.num_txns = 2000;  // 跑2000笔随机测试
        seq.start(env.agt.sqr);

        // 多等几个周期让流水线排空
        #100;
        phase.drop_objection(this);
    endtask

endclass
