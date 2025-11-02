`timescale 1ns / 1ps
module write_back_tb;

reg clk;
reg [3:0] icode;
reg [3:0] rA, rB;
reg [63:0] valE, valM;

wire [63:0] reg_file0, reg_file1, reg_file2, reg_file3, reg_file4, reg_file5, reg_file6, reg_file7, reg_file8, reg_file9, reg_file10, reg_file11, reg_file12, reg_file13, reg_file14;

write_back dut(
    .clk(clk),
    .icode(icode),
    .rA(rA),
    .rB(rB),
    .valE(valE),
    .valM(valM),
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
    icode = 4'b0000;
    rA = 4'b0000;
    rB = 4'b0000;
    valE = 64'b0;
    valM = 64'b0;

    #10 icode = 4'b0010; // comvxx
    #10 rB = 4'b0011;
    #10 valE = 64'd32;
    #10 $display("cmovXX:\t reg_file[%d] = %d", rB, reg_file3);
    #10 $display("");

    #10 icode = 4'b0011; // iirmovq
    #10 rB = 4'b1010;
    #10 valE = 64'd64;
    #10 $display("iirmovq:\t reg_file[%d] = %d", rB, reg_file10);
    #10 $display("");

    #10 icode = 4'b0110; // iopq
    #10 rB = 4'b1110;
    #10 valE = 64'd12;
    #10 $display("iopq:\t reg_file[%d] = %d", rB, reg_file14);
    #10 $display("");

    #10 icode = 4'b0101; // imrmovq
    #10 rA = 4'b0101;
    #10 valM = 64'd48;
    #10 $display("imrmovq:\t reg_file[%d] = %d", rA, reg_file5);
    #10 $display("");

    #10 icode = 4'b1011; // ipopq
    #10 rA = 4'b0101;
	 #10 rB = 4'b0111;
	 #10 valE = 64'd90;
	 #10 $display("ipopq:\t reg_file[%d] = %d and reg_file[4] = %d", rA, reg_file5, reg_file4);
	 #10 $display("");
end 

endmodule
