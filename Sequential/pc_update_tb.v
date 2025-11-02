// Testbench of PC Update module

module pc_update_tb();

reg clk;
reg [3:0] icode;
reg cnd;
reg [63:0] valC, valM, valP;
wire [63:0] PC;

pc_update PC1(
	.clk(clk),
	.icode(icode),
	.cnd(cnd),
	.valC(valC),
	.valM(valM),
	.valP(valP),
	.PC(PC)
);

initial begin
	$dumpfile("pc_update_tb.vcd");
	
	valP = 64'd0;
	valC = 64'd4;
	valM = 64'd200;
	cnd = 0;
	clk = 0;
	
	// nop (1 byte)
	icode = 4'h1;
	valP = 64'd1;	//valP +=1
	#10;
	clk=~clk;
	
	// cmovxx (2 byte)
	icode = 4'h2;
	valP = 64'd3;	//valP +=2
	#10;
	clk=~clk;
	
	// irmovq (10 byte)
	icode = 4'h3;
	valP = 64'd13; //valP +=10
	#10;
	clk=~clk;
	
	// rmmovq (10 byte)
	icode = 4'h4;
	valP = 64'd23; //valP +=10
	#10;
	clk=~clk;
	
	// mrmovq (10 byte)
	icode = 4'h5;
	valP = 64'd33; //valP +=10
	#10;
	clk=~clk;
	
	// opq (2 byte)
	icode = 4'h6;
	valP = 64'd35; //valP +=2
	#10;
	clk=~clk;
	
	// jXX
		//for cnd = 0, i.e. condition not met
	icode = 4'h7;
	valC = 64'd70;	//destination togo if jump was taken
	valP = 64'd44; //valP +=9
	#10;
	clk=~clk;
		//for cnd = 1, i.e. condition met and jump taken
	cnd = 1;
	valP = 64'd53; // but PC = valC i.e. 70
	#10;
	clk=~clk;
	
	// call
	icode = 4'h8;
	valP = 64'd79;
	valC = 64'd100; // PC = valC
	#10;
	clk=~clk;
	
	// ret
	icode = 4'h9;
	valP = 64'd80;	// PC = valM i.e. 200
	#10;
	clk=~clk;
	
	// pushq (2 byte)
	icode = 4'hA;
	valP = 64'd202;
	#10;
	clk=~clk;
	
	// popq (2 byte)
	icode = 4'hB;
	valP = 64'd204;
	#10;
	clk=~clk;
	
	
end

initial begin
	$monitor("clk=%d icode=%b valC=%d valM=%d valP=%d -- PC=%d\n",clk,icode,valC,valM,valP,PC);
end

endmodule
