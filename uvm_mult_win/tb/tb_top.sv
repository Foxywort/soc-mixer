// ============================================================
// tb_top.sv - 顶层TB（例化DUT、生成时钟、启动UVM）
// ============================================================
`timescale 1ns/1ps

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "mult_if.sv"
`include "mult_transaction.sv"
`include "mult_sequence.sv"
`include "mult_driver.sv"
`include "mult_monitor.sv"
`include "mult_scoreboard.sv"
`include "mult_agent.sv"
`include "mult_env.sv"
`include "mult_test.sv"

module tb_top;

    logic clk;
    initial clk = 0;
    always #5 clk = ~clk;  // 100MHz

    mult_if dut_if(.clk(clk));

    multiplier_16x16 u_dut(
        .clk       (clk),
        .op_a      (dut_if.op_a),
        .op_b      (dut_if.op_b),
        .multi_out (dut_if.multi_out)
    );

    initial begin
        uvm_config_db #(virtual mult_if)::set(null, "*", "vif", dut_if);
        run_test("mult_test");
    end


endmodule
