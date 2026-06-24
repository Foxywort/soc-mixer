module dds_dac_top(
    input           sys_clk,
    input           sys_rst_n,

    // DAC1：混频信号输出
    output [7:0]    dac1_data,
    output          dac1_clk,

    // DAC2：原始信号输出（对比用）
    output [7:0]    dac2_data,
    output          dac2_clk
);

    wire        dds1_valid, dds2_valid;
    wire [7:0]  dds1_out,   dds2_out;

    dds_compiler_0 u_dds1 (
        .aclk                (sys_clk),
        .m_axis_data_tvalid  (dds1_valid),
        .m_axis_data_tdata   (dds1_out)
    );

    dds_compiler_1 u_dds2 (
        .aclk                (sys_clk),
        .m_axis_data_tvalid  (dds2_valid),
        .m_axis_data_tdata   (dds2_out)
    );

    wire [15:0] mult_a = {{8{dds1_out[7]}}, dds1_out};
    wire [15:0] mult_b = {{8{dds2_out[7]}}, dds2_out};
    wire [31:0] mult_result;

    multiplier_16x16 u_mult(
        .clk       (sys_clk),
        .op_a      (mult_a),
        .op_b      (mult_b),
        .multi_out (mult_result)
    );

    // 取[15:8]归一化到8bit，再+128转无符号
    reg [7:0] dac1_data_r;
    reg [7:0] dac2_data_r;

    always @(posedge sys_clk or negedge sys_rst_n) begin
        if (!sys_rst_n) begin
            dac1_data_r <= 8'd128;
            dac2_data_r <= 8'd128;
        end else begin
            dac1_data_r <= mult_result[15:8] + 8'd128;   
            dac2_data_r <= dds1_out + 8'd128;            
        end
    end

    assign dac1_data = dac1_data_r;
    assign dac2_data = dac2_data_r;
    assign dac1_clk  = sys_clk;
    assign dac2_clk  = sys_clk;

endmodule