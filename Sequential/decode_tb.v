`timescale 1ns/1ps 

module decode_tb();

	reg clk;
	reg [3:0] icode;
	reg [3:0] rA;
	reg [3:0] rB;
	reg [63:0] reg_file0, reg_file1, reg_file2, reg_file3, reg_file4, reg_file5, reg_file6, reg_file7, reg_file8, reg_file9, reg_file10, reg_file11, reg_file12, reg_file13, reg_file14;
	wire [63:0] valA;
	wire [63:0] valB;
	
	decode dut (
		.clk(clk),
		.icode(icode),
		.rA(rA),
		.rB(rB),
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
		.reg_file14(reg_file14),
		.valA(valA),
		.valB(valB)
	);
	
	// Clock generator
	always begin
		#5 clk = ~clk;
	end

	initial begin
		clk = 0;
		icode = 4'h2; //cmovxx
		rA = 4'h0;
		rB = 4'h1;
		reg_file0 = 64'd32;
		reg_file1 = 64'd12;
		reg_file2 = 64'd52;
		reg_file3 = 64'd72;
		reg_file4 = 64'd172;
		#10;
		$display("valA: %d, valB: %d	cmovXX", valA, valB);
		
		icode = 4'h3; //opq
		rA = 4'h2;
		rB = 4'h1;
		#10;
		$display("valA: %d, valB: %d	opq", valA, valB);
		
		
		icode = 4'h9; //ret
		rA = 4'h2;
		rB = 4'h1;
		#10;
		$display("valA: %d, valB: %d	ret", valA, valB);
		
		$finish;
	end
	
endmodule
