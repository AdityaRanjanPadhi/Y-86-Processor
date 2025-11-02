module fetch_reg(
    input clk,
    input [63:0] PC_pred,
    output reg [63:0] F_PC_pred
);

    always @(posedge clk) F_PC_pred <= PC_pred;

endmodule