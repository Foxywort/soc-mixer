// ============================================================
// mult_scoreboard.sv - 记分板（对比结果 + 功能覆盖率）
// ============================================================
class mult_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(mult_scoreboard)

    uvm_analysis_imp #(mult_transaction, mult_scoreboard) imp;

    int pass_cnt = 0;
    int fail_cnt = 0;

    // ---------- 功能覆盖率 ----------
    mult_transaction cov_txn;

    covergroup cg_mult;
        cp_a: coverpoint cov_txn.op_a {
            bins zero    = {0};
            bins max_val = {16'hFFFF};
            bins low     = {[1:255]};
            bins mid     = {[256:65534]};
        }
        cp_b: coverpoint cov_txn.op_b {
            bins zero    = {0};
            bins max_val = {16'hFFFF};
            bins low     = {[1:255]};
            bins mid     = {[256:65534]};
        }
        cross_ab: cross cp_a, cp_b;  // 交叉覆盖
    endgroup

    function new(string name, uvm_component parent);
        super.new(name, parent);
        cg_mult = new();
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        imp = new("imp", this);
    endfunction

    // 每收到一笔事务就检查
    function void write(mult_transaction txn);
        logic [31:0] expected;
        expected = txn.op_a * txn.op_b;  // 参考模型：直接乘

        // 采样覆盖率
        cov_txn = txn;
        cg_mult.sample();

        if (txn.multi_out === expected) begin
            pass_cnt++;
        end else begin
            fail_cnt++;
            `uvm_error("SCB", $sformatf(
                "MISMATCH! op_a=0x%04h, op_b=0x%04h, got=0x%08h, exp=0x%08h",
                txn.op_a, txn.op_b, txn.multi_out, expected))
        end
    endfunction

    function void report_phase(uvm_phase phase);
        `uvm_info("SCB", $sformatf("===== Result: PASS=%0d, FAIL=%0d =====", pass_cnt, fail_cnt), UVM_LOW)
        `uvm_info("SCB", $sformatf("Coverage = %.1f%%", cg_mult.get_coverage()), UVM_LOW)
    endfunction

endclass
