// ============================================================
// mult_monitor.sv - 监视器（采集DUT输入输出送给scoreboard）
// ============================================================
class mult_monitor extends uvm_monitor;

    `uvm_component_utils(mult_monitor)

    virtual mult_if vif;

    uvm_analysis_port #(mult_transaction) ap;  // 分析端口

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        ap = new("ap", this);
        if (!uvm_config_db #(virtual mult_if)::get(this, "", "vif", vif))
            `uvm_fatal("MON", "Failed to get virtual interface!")
    endfunction

    task run_phase(uvm_phase phase);
        mult_transaction txn;
        forever begin
            @(posedge vif.clk);
            // 等一拍，采集DUT打拍后的输出
            @(posedge vif.clk);
            txn = mult_transaction::type_id::create("txn");
            txn.op_a      = vif.op_a;
            txn.op_b      = vif.op_b;
            txn.multi_out  = vif.multi_out;
            ap.write(txn);  // 发送给scoreboard
        end
    endtask

endclass
