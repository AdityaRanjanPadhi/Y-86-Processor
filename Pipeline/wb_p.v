module wb_p(
    input clk,
    input [3:0] W_icode,
    input [63:0] W_valE, W_valM,
    input [3:0] W_dstE, W_dstM,

    output reg [63:0] reg_file0,
    output reg [63:0] reg_file1,
    output reg [63:0] reg_file2,
    output reg [63:0] reg_file3,
    output reg [63:0] reg_file4,
    output reg [63:0] reg_file5,
    output reg [63:0] reg_file6,
    output reg [63:0] reg_file7,
    output reg [63:0] reg_file8,
    output reg [63:0] reg_file9,
    output reg [63:0] reg_file10,
    output reg [63:0] reg_file11,
    output reg [63:0] reg_file12,
    output reg [63:0] reg_file13,
    output reg [63:0] reg_file14
);
    reg [63:0] reg_mem [0:14];
    integer i;
    initial begin
        for (i = 0; i < 15; i = i + 1) begin
            reg_mem[i] = 0;
        end
    end

    always @(posedge clk)begin
        case(W_icode)

        // cmovxx irmovq opq
        4'h2, 4'h3, 4'h6: reg_mem[W_dstE] = W_valE;

        // mrmovq
        4'h5: reg_mem[W_dstM] = W_valM; 

        // call ret pushq
        4'h8, 4'h9, 4'hA: reg_mem[4'h4] = W_valE; 

        // popq
        4'hB: begin 
            reg_mem[4'h4] = W_valE;
            reg_mem[W_dstM] = W_valM;
        end

        endcase
    end

    always @(*) begin
        reg_file0 = reg_mem[0];
        reg_file1 = reg_mem[1];
        reg_file2 = reg_mem[2];
        reg_file3 = reg_mem[3];
        reg_file4 = reg_mem[4];
        reg_file5 = reg_mem[5];
        reg_file6 = reg_mem[6];
        reg_file7 = reg_mem[7];
        reg_file8 = reg_mem[8];
        reg_file9 = reg_mem[9];
        reg_file10 = reg_mem[10];
        reg_file11 = reg_mem[11];
        reg_file12 = reg_mem[12];
        reg_file13 = reg_mem[13];
        reg_file14 = reg_mem[14];      
    end

endmodule