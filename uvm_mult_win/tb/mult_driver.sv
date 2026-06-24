// ============================================================
// mult_driver.sv - 驱动器（把事务驱动到DUT接口上）
// ============================================================
class mult_driver extends uvm_driver #(mult_transaction);

    `uvm_component_utils(mult_driver)

    virtual mult_if vif;  // 虚接口

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db #(virtual mult_if)::get(this, "", "vif", vif))
            `uvm_fatal("DRV", "Failed to get virtual interface!")
    endfunction

    task run_phase(uvm_phase phase);
        mult_transaction txn;
        forever begin
            seq_item_port.get_next_item(txn);
            // 在时钟上升沿驱动信号
            @(posedge vif.clk);
            vif.op_a <= txn.op_a;
            vif.op_b <= txn.op_b;
            seq_item_port.item_done();
        end
    endtask

endclass
