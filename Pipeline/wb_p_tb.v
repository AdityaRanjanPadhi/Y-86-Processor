module wb_p_tb;

    // Inputs
    reg clk;
    reg [3:0] W_icode;
    reg [63:0] W_valE, W_valM;
    reg [3:0] W_dstE, W_dstM;

    // Outputs
    wire [63:0] reg_file0;
    wire [63:0] reg_file1;
    wire [63:0] reg_file2;
    wire [63:0] reg_file3;
    wire [63:0] reg_file4;
    wire [63:0] reg_file5;
    wire [63:0] reg_file6;
    wire [63:0] reg_file7;
    wire [63:0] reg_file8;
    wire [63:0] reg_file9;
    wire [63:0] reg_file10;
    wire [63:0] reg_file11;
    wire [63:0] reg_file12;
    wire [63:0] reg_file13;
    wire [63:0] reg_file14;

    // Instantiate the unit under test (UUT)
    wb_p uut (
        .clk(clk),
        .W_icode(W_icode),
        .W_valE(W_valE),
        .W_valM(W_valM),
        .W_dstE(W_dstE),
        .W_dstM(W_dstM),
        .reg_file0(reg_file0),
        .reg_file1(reg_file1),
        .reg_file2(reg_file2),
        .reg_file3(reg_file3),
        .reg_file4(reg_file4),
        .reg_file5(reg_file5),
        .reg_file6(reg_file6),
        .reg_file7(reg_file7),
        .reg_file8(reg_file8),
        .reg_file9(reg_file9),
        .reg_file10(reg_file10),
        .reg_file11(reg_file11),
        .reg_file12(reg_file12),
        .reg_file13(reg_file13),
        .reg_file14(reg_file14)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end 

    initial begin
        W_icode = 2;
        W_dstE = 3;
        W_valE = 56;
        W_dstM = 13;
        W_valM = 36;
        #10
        W_icode = 5;
        #10
        W_icode = 11;
        #10
        $finish;
    end

    initial begin
        $monitor("clk: %d, W_icode: %d, W_valE: %d, W_valM: %d, W_dstE: %d, W_dstM: %d, reg_file0: %d, reg_file1: %d, reg_file2: %d, reg_file3: %d, reg_file4: %d, reg_file5: %d, reg_file6: %d, reg_file7: %d, reg_file8: %d, reg_file9: %d, reg_file10: %d, reg_file11: %d, reg_file12: %d, reg_file13: %d, reg_file14: %d", 
                    clk, W_icode, W_valE, W_valM, W_dstE, W_dstM, reg_file0, reg_file1, reg_file2, reg_file3, reg_file4, reg_file5, reg_file6, reg_file7, reg_file8, reg_file9, reg_file10, reg_file11, reg_file12, reg_file13, reg_file14);
    end

endmodule