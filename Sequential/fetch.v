module fetch(
	input clk,
	input [63:0] PC,
	output reg [3:0] icode,
	output reg [3:0] ifun,
	output reg [3:0] rA,
	output reg [3:0] rB, 
	output reg [63:0] valC,
	output reg [63:0] valP,
	output reg instr_valid,
	output reg imem_error,
	output reg hlt
);

reg [7:0] instr_mem[1023:0]; // 1024 elements of 8 bits each

initial begin
// add instruction memory code 
	//nop
	instr_mem[0]  = 8'h10; // PC += 1
	//rrmovq
	instr_mem[1]  = 8'h20; // PC += 2
	instr_mem[2]  = 8'h67; // rA:6, rB:7
	//irmovq
	instr_mem[3]  = 8'h30; // PC += 10
	instr_mem[4]  = 8'hF3; // rA:F, rB:3
	instr_mem[5]  = 8'h2;
	instr_mem[6]  = 8'h0;
	instr_mem[7]  = 8'h0;
	instr_mem[8]  = 8'h0;
	instr_mem[9]  = 8'h0;
	instr_mem[10] = 8'h0; 
	instr_mem[11] = 8'h0; 
	instr_mem[12] = 8'h0; 
	// after this register 3 has value 2 stored
	//rmmovq
	instr_mem[13] = 8'h40; // PC += 10
	instr_mem[14] = 8'hA3; // rA:A, rB:3
	instr_mem[15] = 8'hF2;
	instr_mem[16] = 8'h0;
	instr_mem[17] = 8'h0;
	instr_mem[18] = 8'h0;
	instr_mem[19] = 8'h0;
	instr_mem[20] = 8'h0; 
	instr_mem[21] = 8'h0; 
	instr_mem[22] = 8'h0; 
	//mrmovq
	instr_mem[23] = 8'h50; // PC += 10
	instr_mem[24] = 8'hA3; // rA:A, rB:3
	instr_mem[25] = 8'hF2;
	instr_mem[26] = 8'h0;
	instr_mem[27] = 8'h0;
	instr_mem[28] = 8'h0;
	instr_mem[29] = 8'h0;
	instr_mem[30] = 8'h0; 
	instr_mem[31] = 8'h0; 
	instr_mem[32] = 8'h0;
	//irmovq
	instr_mem[33] = 8'h30; // PC += 10
	instr_mem[34] = 8'hF5; // rA:F, rB:5
	instr_mem[35] = 8'h8;
	instr_mem[36] = 8'h0;
	instr_mem[37] = 8'h0;
	instr_mem[38] = 8'h0;
	instr_mem[39] = 8'h0;
	instr_mem[40] = 8'h0; 
	instr_mem[41] = 8'h0; 
	instr_mem[42] = 8'h0; 
	// after this register 5 has value 8 stored
	//opq(add)
	instr_mem[43] = 8'h60; //PC+=2 
	instr_mem[44] = 8'h53; //8+2=10 stored in rB=3
	//opq(xor)
	instr_mem[33] = 8'h63; //PC+=2 
	instr_mem[34] = 8'h53; 
	//cmovne
	instr_mem[35] = 8'h21; //PC+=2 
	instr_mem[36] = 8'h54;
	//jmp
	instr_mem[37] = 8'h70; //PC+=9
	instr_mem[38] = 8'h32; //D=50
	instr_mem[39] = 8'h0;
	instr_mem[40] = 8'h0;
	instr_mem[41] = 8'h0;
	instr_mem[42] = 8'h0;
	instr_mem[43] = 8'h0;
	instr_mem[44] = 8'h0;
	instr_mem[45] = 8'h0;
	//nop (doesn't matter as unconditional jumpto 50)
	instr_mem[46] = 8'h10;
	instr_mem[47] = 8'h10;
	instr_mem[48] = 8'h10;
	instr_mem[49] = 8'h10;
	//ret 
	instr_mem[50] = 8'h90;
	//halt
	instr_mem[51] = 8'h00;
	end

always @(*)
begin
	if (PC>1023)
	begin
		imem_error = 1;	//instruction address not valid
	end
	
	else
	begin
		imem_error = 0;
//		split sp1(instr_mem[PC], icode, ifun);
		
		icode = instr_mem[PC][7:4];	//icode is the upper 4 bytes
		ifun = instr_mem[PC][3:0];	//ifun is the lower 4 bytes
		instr_valid = 1;
		
		case(icode)
		
		4'h0: //halt
		begin
			hlt = 1;
			valP = PC + 64'd1;
		end 
		
		4'h1: //nop
		begin
			valP = PC + 64'd1;
		end
		
		4'h2: //cmovxx
		begin
			rA = instr_mem[PC+1][7:4];
			rB = instr_mem[PC+1][3:0];
			valP = PC + 64'd2;
		end
		
		4'h3: //irmovq
		begin
			rA = instr_mem[PC+1][7:4];	//we should put F here??
			rB = instr_mem[PC+1][3:0];
			valC = {instr_mem[PC+9],instr_mem[PC+8],instr_mem[PC+7],instr_mem[PC+6],instr_mem[PC+5],instr_mem[PC+4],instr_mem[PC+3],instr_mem[PC+2]};
			valP = PC + 64'd10;
		end
		
		4'h4: //rmmovq
		begin
			rA = instr_mem[PC+1][7:4];	
			rB = instr_mem[PC+1][3:0];
			valC = {instr_mem[PC+9],instr_mem[PC+8],instr_mem[PC+7],instr_mem[PC+6],instr_mem[PC+5],instr_mem[PC+4],instr_mem[PC+3],instr_mem[PC+2]};
			valP = PC + 64'd10;
		end
		
		4'h5: //mrmovq
		begin
			rA = instr_mem[PC+1][7:4];	
			rB = instr_mem[PC+1][3:0];
			valC = {instr_mem[PC+9],instr_mem[PC+8],instr_mem[PC+7],instr_mem[PC+6],instr_mem[PC+5],instr_mem[PC+4],instr_mem[PC+3],instr_mem[PC+2]};
			valP = PC + 64'd10;
		end
		
		4'h6: //OPq
		begin
			rA = instr_mem[PC+1][7:4];
			rB = instr_mem[PC+1][3:0];
			valP = PC + 64'd2;
		end
		
		4'h7: //jXX
		begin
			valC = {instr_mem[PC+9],instr_mem[PC+8],instr_mem[PC+7],instr_mem[PC+6],instr_mem[PC+5],instr_mem[PC+4],instr_mem[PC+3],instr_mem[PC+2]};
			valP = PC + 64'd9;
		end
		
		4'h8: //call
		begin
			valC = {instr_mem[PC+9],instr_mem[PC+8],instr_mem[PC+7],instr_mem[PC+6],instr_mem[PC+5],instr_mem[PC+4],instr_mem[PC+3],instr_mem[PC+2]};
			valP = PC + 64'd9;
		end
		
		4'h9: //ret
		begin
			valP = PC + 64'd1;
		end
		
		4'hA: //pushq
		begin
			rA = instr_mem[PC+1][7:4];
			rB = instr_mem[PC+1][3:0];
			valP = PC + 64'd2;
		end
		
		4'hB: //popq
		begin
			rA = instr_mem[PC+1][7:4];
			rB = instr_mem[PC+1][3:0];
			valP = PC + 64'd2;
		end
		
		default: instr_valid = 0;
		
		endcase
	end
end
endmodule
	