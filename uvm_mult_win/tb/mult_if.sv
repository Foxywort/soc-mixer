// ============================================================
// mult_if.sv - 接口（连接TB和DUT的桥梁）
// ============================================================
interface mult_if(input logic clk);
    logic [15:0] op_a;
    logic [15:0] op_b;
    logic [31:0] multi_out;
endinterface
