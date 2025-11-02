module write_back(
	input clk,
	input [3:0] icode,rA,rB,
	input [63:0] valE,valM,
	output reg [63:0] reg_file0, reg_file1, reg_file2, reg_file3, reg_file4, reg_file5, reg_file6, reg_file7, reg_file8, reg_file9, reg_file10, reg_file11,
	reg_file12, reg_file13, reg_file14
);

reg [63:0] reg_mem [0:14];
integer i;
initial begin
	for(i=0;i<15;i=i+1) begin
		reg_mem[i] = 64'b0;
	end
end

always@(*)
begin

	// comvxx and iirmovq and iopq
	if ((icode==4'h2)||(icode==4'h3)||(icode==4'h6))	reg_mem[rB]=valE;
	
	// imrmovq and ipopq
	if((icode==4'h5)||(icode==4'hB))	reg_mem[rA]=valM;
	
	// ipopq and ret and call and ipushq
	if((icode==4'hB)||(icode==4'hA)||(icode==4'h9)||(icode==4'h8))	reg_mem[4]=valE;

end

always @(*) 
begin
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
