// ============================================================
// mult_sequence.sv - 序列（产生随机事务）
// ============================================================
class mult_sequence extends uvm_sequence #(mult_transaction);

    `uvm_object_utils(mult_sequence)

    int num_txns = 1000;  // 发送1000笔随机事务

    function new(string name = "mult_sequence");
        super.new(name);
    endfunction

    task body();
        mult_transaction txn;
        repeat(num_txns) begin
            txn = mult_transaction::type_id::create("txn");
            start_item(txn);
            assert(txn.randomize()) else `uvm_fatal("SEQ", "Randomize failed!")
            finish_item(txn);
        end
    endtask

endclass
