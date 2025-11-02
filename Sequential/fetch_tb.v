module fetch_tb();

reg clk;
reg [63:0] PC;
wire [3:0] icode;
wire [3:0] ifun;
wire [3:0] rA;
wire [3:0] rB; 
wire [63:0] valC;
wire [63:0] valP;
wire instr_valid;
wire imem_error;
wire hlt;

fetch fetch1(
 .clk(clk),
 .PC(PC),
 .icode(icode),
 .ifun(ifun),
 .rA(rA),
 .rB(rB),
 .valC(valC),
 .valP(valP),
 .instr_valid(instr_valid),
 .imem_error(imem_error),
 .hlt(hlt)
);

// Clock generator
always begin
	#5 clk = ~clk;
end

initial begin 
 clk=0;
 PC=64'd0;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;#10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 #10 PC=valP;
 
 $finish;

end 

initial begin
	$monitor("clk=%d PC=%d icode=%b ifun=%b rA=%b rB=%b,valC=%d,valP=%d\n",clk,PC,icode,ifun,rA,rB,valC,valP);
end
	
endmodule