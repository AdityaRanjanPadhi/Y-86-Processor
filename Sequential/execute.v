module execute(
  input clk,
  input [3:0] icode,ifun,
  input [63:0] valA,valB,valC,
  output reg [63:0] valE,
  output reg cnd,zf,sf,of
);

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
	cnd = 1'b0;
	
	if(icode==4'h2)begin	//cmovXX
		if(ifun==4'h0) cnd=1;
		else if (ifun==4'h1) begin
			inA=of;
			inB=sf;
			inA=x_out;
			inB=zf;
			if(o_out==1'b1) cnd=1;
		end
		else if (ifun==4'h2) begin
			inA=of;
			inB=sf;
			if(x_out==1'b1) cnd=1;
		end
		else if ((ifun==4'h3)&& zf) cnd=1;
		else if ((ifun==4'h4)&& (zf==1'b0)) cnd=1;
		else if (ifun==4'h5) begin
			inA=of;
			inB=sf;
			inA=x_out;
			if(n_out==1'b1) cnd=1;
		end
		else if (ifun==4'h6) begin
			inA=of;
			inB=sf;
			inA=x_out;
			if((n_out==1'b1)&&(zf==1'b0)) cnd=1;
		end
		aluA = valA;
		aluB = valB;
		alufun = 2'b0;
	end
	
	// for irmovq
	else if (icode == 4'h3)begin	
		aluA = valC;
		aluB = 64'b0;
		alufun = 2'b0;
	end
	
	// for rrmovq or mrmovq
	else if ((icode == 4'h4)||(icode == 4'h5))begin	
		aluA = valC;
		aluB = valB;
		alufun = 2'b0;
	end
	
	// for opq
	else if (icode==4'h6) begin
		aluA = valA;
		aluB = valB;
		alufun = ifun[1:0];
	end
	
	if(icode==4'h7)begin	//jXX
		if(ifun==4'h0) cnd=1;
		else if (ifun==4'h1) begin
			inA=of;
			inB=sf;
			inA=x_out;
			inB=zf;
			if(o_out==1'b1) cnd=1;
		end
		else if (ifun==4'h2) begin
			inA=of;
			inB=sf;
			if(x_out==1'b1) cnd=1;
		end
		else if ((ifun==4'h3)&& zf) cnd=1;
		else if ((ifun==4'h4)&& (zf==1'b0)) cnd=1;
		else if (ifun==4'h5) begin
			inA=of;
			inB=sf;
			inA=x_out;
			if(n_out==1'b1) cnd=1;
		end
		else if (ifun==4'h6) begin
			inA=of;
			inB=sf;
			inA=x_out;
			if((n_out==1'b1)&&(zf==1'b0)) cnd=1;
		end
		aluA = valA;
		aluB = valB;
		alufun = 2'b0;
	end
	
	// for call or push
	else if ((icode == 4'h8)||(icode == 4'hA))begin	
		aluA = -64'd8;
		aluB = valB;
		alufun = 2'b0;
	end
	
	// for ret or pop
	else if ((icode == 4'h9)||(icode == 4'hB))begin	
		aluA = 64'd8;
		aluB = valB;
		alufun = 2'b0;
	end
	valE = alu_out;


end



//initial begin
//	zf=1'b0;
//	sf=1'b0;
//	of=1'b0;
//	cnd=1'b0;
//end

always@(aluA or aluB or alu_out)
begin
//	if(icode==4'h6 && clk==1)
//	begin
		zf=(alu_out==64'b0);
		sf=(alu_out<1'b0);
		of=(aluA<1'b0==aluB<1'b0)&&(alu_out<1'b0!=aluA<1'b0);
//	end
end
//
//always@(*)
//begin
//	// for cmovXX
//	cnd = 1'b0
//	if(icode==4'h2)begin
//		//rrmovq (unconditional move); cmovle; cmovl; cmove; cmovne; cmovge; cmovg
//		if((ifun==4'h0)||((ifun==4'h1)&&((sf^of)||zf))||((ifun==4'h2)&&(sf^of))||
//			((ifun==4'h3) && zf)||((ifun==4'h4) && !zf)||((ifun==4'h5) && !(sf^of))||
//			((ifun==4'h6) && !(sf^of) && (!zf))) begin
//		cnd=1;
//		end
//		aluA = valA;
//		aluB = 64'b0;
//		alufun = 2'b0;
//	end
//	
//	// for irmovq
//	else if (icode == 4'h3)begin	
//		aluA = valC;
//		aluB = 64'b0;
//		alufun = 2'b0;
//	end
//	
//	// for rrmovq or mrmovq
//	else if ((icode == 4'h4)||(icode == 4'h5))begin	
//		aluA = valC;
//		aluB = valB;
//		alufun = 2'b0;
//	end
//	
//	// for opq
//	else if (icode==4'h6) begin
//		aluA = valA;
//		aluB = valB;
//		alufun = ifun[1:0];
//	end
//	
//	// for jXX
//	else if (icode==4'h7) begin
//		if((ifun==4'h0)||((ifun==4'h1)&&((sf^of)||zf))||((ifun==4'h2)&&(sf^of))||
//			((ifun==4'h3) && zf)||((ifun==4'h4) && !zf)||((ifun==4'h5) && !(sf^of))||
//			((ifun==4'h6) && !(sf^of) && (!zf))) begin
//			cnd = 1;
//		end
//	end
//	
//	// for call or push
//	else if ((icode == 4'h8)||(icode == 4'hA))begin	
//		aluA = -64'd8;
//		aluB = valB;
//		alufun = 2'b0;
//	end
//	
//	// for ret or pop
//	else if ((icode == 4'h9)||(icode == 4'hB))begin	
//		aluA = 64'd8;
//		aluB = valB;
//		alufun = 2'b0;
//	end
//	valE = alu_out;

//end

endmodule


