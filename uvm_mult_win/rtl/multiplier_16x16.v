module multiplier_16x16(
    input         clk,
    input  [15:0] op_a,
    input  [15:0] op_b,
    output reg [31:0] multi_out
);

    wire [31:0] partial [15:0]; //32位宽，16行的部分积，有16个这样的元素，索引是从0到15

    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin : gen_partial
            assign partial[i] = (op_b[i]) ? ({{16{1'b0}}, op_a} << i) : 32'd0;
        end
    endgenerate

    wire [31:0] sum;
    assign sum = partial[0]  + partial[1]  + partial[2]  + partial[3]
               + partial[4]  + partial[5]  + partial[6]  + partial[7]
               + partial[8]  + partial[9]  + partial[10] + partial[11]
               + partial[12] + partial[13] + partial[14] + partial[15];

    always @(posedge clk) begin
        multi_out <= sum;
    end

endmodule
