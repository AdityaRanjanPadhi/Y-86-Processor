`include "ALU.v"
module execute_p(
  input clk,
  input [3:0] E_stat, E_icode,E_ifun,
  input [63:0] E_valC,E_valA,E_valB,
  input [3:0] E_dstE, E_dstM,
  output reg [3:0] e_stat, e_icode,
  output reg [63:0] e_valE,e_valA,
  output reg [3:0] e_dstE, e_dstM,
  output reg e_cnd,zf,sf,of
);

always @(*) begin
	e_stat = E_stat;
	e_icode = E_icode;
	e_dstM = E_dstM;
end

always @(*) begin
	// conditional move when condition not met
	e_dstE = ((E_icode == 4'h2) && (!e_cnd))? 4'hF:E_dstE;
end

reg signed [63:0] aluA;
reg signed [63:0] aluB;
reg [1:0] alufun;
wire signed [63:0] alu_out;
wire overflow;
ALU alu(
	.A(aluA),
	.B(aluB),
	.S(alufun),
	.Carry(overflow),
	.Output(alu_out)
);

reg inA;
reg inB;
reg x_out;
reg a_out;
reg o_out;
reg n_out;

always @(inA or inB) begin
	a_out = inA & inB;
	o_out = inA | inB;
	x_out = inA ^ inB;
	n_out = ~inA;
end

always @(*) begin
	e_cnd = 1'b0;
	
	if(E_icode==4'h2)begin	//cmovXX
		if(E_ifun==4'h0) e_cnd=1;
		else if (E_ifun==4'h1) begin
			inA=of;
			inB=sf;
			inA=x_out;
			inB=zf;
			if(o_out==1'b1) e_cnd=1;
		end
		else if (E_ifun==4'h2) begin
			inA=of;
			inB=sf;
			if(x_out==1'b1) e_cnd=1;
		end
		else if ((E_ifun==4'h3)&& zf) e_cnd=1;
		else if ((E_ifun==4'h4)&& (zf==1'b0)) e_cnd=1;
		else if (E_ifun==4'h5) begin
			inA=of;
			inB=sf;
			inA=x_out;
			if(n_out==1'b1) e_cnd=1;
		end
		else if (E_ifun==4'h6) begin
			inA=of;
			inB=sf;
			inA=x_out;
			if((n_out==1'b1)&&(zf==1'b0)) e_cnd=1;
		end
		aluA = E_valA;
		aluB = E_valB;
		alufun = 2'b0;
	end
	
	// for irmovq
	else if (E_icode == 4'h3)begin	
		aluA = E_valC;
		aluB = 64'b0;
		alufun = 2'b0;
	end
	
	// for rmmovq or mrmovq
	else if ((E_icode == 4'h4)||(E_icode == 4'h5))begin	
		aluA = E_valC;
		aluB = E_valB;
		alufun = 2'b0;
	end
	
	// for opq
	else if (E_icode==4'h6) begin
		aluA = E_valA;
		aluB = E_valB;
		alufun = E_ifun[1:0];
	end
	
	if(E_icode==4'h7)begin	//jXX
		if(E_ifun==4'h0) e_cnd=1;
		else if (E_ifun==4'h1) begin
			inA=of;
			inB=sf;
			inA=x_out;
			inB=zf;
			if(o_out==1'b1) e_cnd=1;
		end
		else if (E_ifun==4'h2) begin
			inA=of;
			inB=sf;
			if(x_out==1'b1) e_cnd=1;
		end
		else if ((E_ifun==4'h3)&& zf) e_cnd=1;
		else if ((E_ifun==4'h4)&& (zf==1'b0)) e_cnd=1;
		else if (E_ifun==4'h5) begin
			inA=of;
			inB=sf;
			inA=x_out;
			if(n_out==1'b1) e_cnd=1;
		end
		else if (E_ifun==4'h6) begin
			inA=of;
			inB=sf;
			inA=x_out;
			if((n_out==1'b1)&&(zf==1'b0)) e_cnd=1;
		end
		aluA = E_valA;
		aluB = E_valB;
		alufun = 2'b0;
	end
	
	// for call or push
	else if ((E_icode == 4'h8)||(E_icode == 4'hA))begin	
		aluA = -64'd8;
		aluB = E_valB;
		alufun = 2'b0;
	end
	
	// for ret or pop
	else if ((E_icode == 4'h9)||(E_icode == 4'hB))begin	
		aluA = 64'd8;
		aluB = E_valB;
		alufun = 2'b0;
	end
	e_valE = alu_out;


end



//initial begin
//	zf=1'b0;
//	sf=1'b0;
//	of=1'b0;
//	e_cnd=1'b0;
//end

always@(aluA or aluB or alu_out)
begin
//	if(E_icode==4'h6 && clk==1)
//	begin
		zf=(alu_out==64'b0);
		sf=(alu_out<1'b0);
		of=(aluA<1'b0==aluB<1'b0)&&(alu_out<1'b0!=aluA<1'b0);
//	end
end

endmodule


