module fetch_pc_p(
    input clk,
    // input [63:0]f_pc; //selected PC
	input [3:0] M_icode,
	input M_cnd,
	input[63:0] M_valA,
	input [3:0] W_icode,
	input[63:0] W_valM, F_PC_pred,

    output reg [63:0] f_pc,
    output reg [3:0] f_icode,
    output reg [3:0] f_ifun,
    output reg [3:0] f_rA,
    output reg [3:0] f_rB,
    output reg [63:0] f_valC,
    output reg [63:0] f_valP,
    output reg [63:0] PC_pred,
    output reg instr_valid, imem_error,
    output reg [3:0] f_stat
);
reg [7:0] instr_mem[0:1023]; // 1024 elements of 8 bits each
reg hlt;
// reg [63:0] f_pc;
//instruction memory
initial begin
	instr_mem[0] = 8'h1; //nop
	//irmovq
	instr_mem[1]  = 8'h30; // PC += 10
	instr_mem[2]  = 8'hF3; // rA:F, rB:3
	instr_mem[3]  = 8'h2;
	instr_mem[4]  = 8'h0;
	instr_mem[5]  = 8'h0;
	instr_mem[6]  = 8'h0;
	instr_mem[7]  = 8'h0;
	instr_mem[8]  = 8'h0; 
	instr_mem[9]  = 8'h0; 
	instr_mem[10] = 8'h0; 
	//irmovq
	instr_mem[11]  = 8'h30; // PC += 10
	instr_mem[12]  = 8'hF2; // rA:F, rB:2
	instr_mem[13]  = 8'h4;
	instr_mem[14]  = 8'h0;
	instr_mem[15]  = 8'h0;
	instr_mem[16]  = 8'h0;
	instr_mem[17]  = 8'h0;
	instr_mem[18]  = 8'h0; 
	instr_mem[19]  = 8'h0; 
	instr_mem[20] = 8'h0; 
	//opq(add)
	instr_mem[21] = 8'h60; //PC+=2 
	instr_mem[22] = 8'h23; //4+2=6 stored in rB=3

// //     instr_mem[0]  = 8'h20; // PC += 2
// // 	instr_mem[1]  = 8'h67; // rA:6, rB:7
// // 	//irmovq
// // 	instr_mem[2]  = 8'h30; // PC += 10
// // 	instr_mem[3]  = 8'hF3; // rA:F, rB:3
// // 	instr_mem[4]  = 8'h2;
// // 	instr_mem[5]  = 8'h0;
// // 	instr_mem[6]  = 8'h0;
// // 	instr_mem[7]  = 8'h0;
// // 	instr_mem[8]  = 8'h0;
// // 	instr_mem[9] = 8'h0; 
// // 	instr_mem[10] = 8'h0; 
// // 	instr_mem[11] = 8'h0; 
// // // add instruction memory code 
// 	//nop
// 	instr_mem[0]  = 8'h10; // PC += 1
// 	//rrmovq
// 	instr_mem[1]  = 8'h20; // PC += 2
// 	instr_mem[2]  = 8'h67; // rA:6, rB:7
// 	//irmovq
// 	instr_mem[3]  = 8'h30; // PC += 10
// 	instr_mem[4]  = 8'hF3; // rA:F, rB:3
// 	instr_mem[5]  = 8'h2;
// 	instr_mem[6]  = 8'h0;
// 	instr_mem[7]  = 8'h0;
// 	instr_mem[8]  = 8'h0;
// 	instr_mem[9]  = 8'h0;
// 	instr_mem[10] = 8'h0; 
// 	instr_mem[11] = 8'h0; 
// 	instr_mem[12] = 8'h0; 
// 	// after this register 3 has value 2 stored
// 	//rmmovq
// 	instr_mem[13] = 8'h40; // PC += 10
// 	instr_mem[14] = 8'hA3; // rA:A, rB:3
// 	instr_mem[15] = 8'hF2;  //242
// 	instr_mem[16] = 8'h0;
// 	instr_mem[17] = 8'h0;
// 	instr_mem[18] = 8'h0;
// 	instr_mem[19] = 8'h0;
// 	instr_mem[20] = 8'h0; 
// 	instr_mem[21] = 8'h0; 
// 	instr_mem[22] = 8'h0; 
// 	//mrmovq
// 	instr_mem[23] = 8'h50; // PC += 10
// 	instr_mem[24] = 8'hA3; // rA:A, rB:3
// 	instr_mem[25] = 8'hF2;
// 	instr_mem[26] = 8'h0;
// 	instr_mem[27] = 8'h0;
// 	instr_mem[28] = 8'h0;
// 	instr_mem[29] = 8'h0;
// 	instr_mem[30] = 8'h0; 
// 	instr_mem[31] = 8'h0; 
// 	instr_mem[32] = 8'h0;
// 	//irmovq
// 	instr_mem[33] = 8'h30; // PC += 10
// 	instr_mem[34] = 8'hF5; // rA:F, rB:5
// 	instr_mem[35] = 8'h8;
// 	instr_mem[36] = 8'h0;
// 	instr_mem[37] = 8'h0;
// 	instr_mem[38] = 8'h0;
// 	instr_mem[39] = 8'h0;
// 	instr_mem[40] = 8'h0; 
// 	instr_mem[41] = 8'h0; 
// 	instr_mem[42] = 8'h0; 
// 	// after this register 5 has value 8 stored
// 	//opq(add)
// 	instr_mem[43] = 8'h60; //PC+=2 
// 	instr_mem[44] = 8'h53; //8+2=10 stored in rB=3
// 	// //opq(xor)
// 	// instr_mem[33] = 8'h63; //PC+=2 
// 	// instr_mem[34] = 8'h53; 
// 	// //cmovne
// 	// instr_mem[35] = 8'h21; //PC+=2 
// 	// instr_mem[36] = 8'h54;
// 	//jmp
// 	instr_mem[52] = 8'h70; //PC+=9
// 	instr_mem[53] = 8'd65; //D=3
// 	instr_mem[54] = 8'h0;
// 	instr_mem[55] = 8'h0;
// 	instr_mem[56] = 8'h0;
// 	instr_mem[57] = 8'h0;
// 	instr_mem[58] = 8'h0;
// 	instr_mem[59] = 8'h0;
// 	instr_mem[60] = 8'h0;
// 	// //nop (doesn't matter as unconditional jumpto 50)
// 	// instr_mem[46] = 8'h10;
// 	// instr_mem[47] = 8'h10;
// 	// instr_mem[48] = 8'h10;
// 	// instr_mem[49] = 8'h10;
// 	// //ret 
// 	// instr_mem[50] = 8'h90;
// 	// //halt
// 	// instr_mem[51] = 8'h00;

//     instr_mem[65] = 8'h50; // PC += 10
// 	instr_mem[66] = 8'hA3; // rA:A, rB:3
// 	instr_mem[67] = 8'hF2; //242
// 	instr_mem[68] = 8'h0;
// 	instr_mem[69] = 8'h0;
// 	instr_mem[70] = 8'h0;
// 	instr_mem[71] = 8'h0;
// 	instr_mem[72] = 8'h0; 
// 	instr_mem[73] = 8'h0; 
// 	instr_mem[74] = 8'h0;

end

// Select PC block
always @(M_valA or W_valM or F_PC_pred) begin
	// jump not taken
	if(M_icode==4'h7 && !M_cnd) f_pc <= M_valA;
	// return
	else if(W_icode==4'h9) f_pc <= W_valM;
	// otherwise
	else f_pc <= F_PC_pred;
end

always @(*)
begin
	imem_error = 0;
	if (f_pc>1023)
	begin
		imem_error = 1;	//instruction address not valid
	end
	
	else
	begin
        f_icode = instr_mem[f_pc][7:4];	//icode is the upper 4 bits
		f_ifun = instr_mem[f_pc][3:0];	//ifun is the lower 4 bits
		instr_valid = 1;
		
		case(f_icode)
		
		4'h0: //halt
		begin
			hlt = 1;
			f_valP = f_pc + 64'd1;
		end 
		
		4'h1: //nop
		begin
			f_valP = f_pc + 64'd1;
		end
		
		4'h2: //cmovxx
		begin
			f_rA = instr_mem[f_pc+1][7:4];
			f_rB = instr_mem[f_pc+1][3:0];
			f_valP = f_pc + 64'd2;
		end
		
		4'h3: //irmovq
		begin
			f_rA = instr_mem[f_pc+1][7:4];	//we should put F here??
			f_rB = instr_mem[f_pc+1][3:0];
			f_valC = {instr_mem[f_pc+9],instr_mem[f_pc+8],instr_mem[f_pc+7],instr_mem[f_pc+6],instr_mem[f_pc+5],instr_mem[f_pc+4],instr_mem[f_pc+3],instr_mem[f_pc+2]};
			f_valP = f_pc + 64'd10;
		end
		
		4'h4: //rmmovq
		begin
			f_rA = instr_mem[f_pc+1][7:4];	
			f_rB = instr_mem[f_pc+1][3:0];
			f_valC = {instr_mem[f_pc+9],instr_mem[f_pc+8],instr_mem[f_pc+7],instr_mem[f_pc+6],instr_mem[f_pc+5],instr_mem[f_pc+4],instr_mem[f_pc+3],instr_mem[f_pc+2]};
			f_valP = f_pc + 64'd10;
		end
		
		4'h5: //mrmovq
		begin
			f_rA = instr_mem[f_pc+1][7:4];	
			f_rB = instr_mem[f_pc+1][3:0];
			f_valC = {instr_mem[f_pc+9],instr_mem[f_pc+8],instr_mem[f_pc+7],instr_mem[f_pc+6],instr_mem[f_pc+5],instr_mem[f_pc+4],instr_mem[f_pc+3],instr_mem[f_pc+2]};
			f_valP = f_pc + 64'd10;
		end
		
		4'h6: //OPq
		begin
			f_rA = instr_mem[f_pc+1][7:4];
			f_rB = instr_mem[f_pc+1][3:0];
			f_valP = f_pc + 64'd2;
		end
		
		4'h7: //jXX
		begin
			f_valC = {instr_mem[f_pc+8],instr_mem[f_pc+7],instr_mem[f_pc+6],instr_mem[f_pc+5],instr_mem[f_pc+4],instr_mem[f_pc+3],instr_mem[f_pc+2],instr_mem[f_pc+1]};
			f_valP = f_pc + 64'd9;
		end
		
		4'h8: //call
		begin
			f_valC = {instr_mem[f_pc+8],instr_mem[f_pc+7],instr_mem[f_pc+6],instr_mem[f_pc+5],instr_mem[f_pc+4],instr_mem[f_pc+3],instr_mem[f_pc+2],instr_mem[f_pc+1]};
			f_valP = f_pc + 64'd9;
		end
		
		4'h9: //ret
		begin
			f_valP = f_pc + 64'd1;
		end
		
		4'hA: //pushq
		begin
			f_rA = instr_mem[f_pc+1][7:4];
			f_rB = instr_mem[f_pc+1][3:0];
			f_valP = f_pc + 64'd2;
		end
		
		4'hB: //popq
		begin
			f_rA = instr_mem[f_pc+1][7:4];
			f_rB = instr_mem[f_pc+1][3:0];
			f_valP = f_pc + 64'd2;
		end
		
		default: instr_valid = 0;
		
		endcase

    end

end

//setting PC_pred
always @(f_icode, f_valC, f_valP) begin
    case(f_icode)
        4'h7: PC_pred = f_valC;
        4'h8: PC_pred = f_valC;
        default: PC_pred = f_valP;
    endcase
end

// setting f_stat
always @(*) begin
    if(imem_error)begin
        f_stat[0] = 0;
        f_stat[1] = 0;
        f_stat[2] = 0;
        f_stat[3] = 1;
    end
    else if(!instr_valid)begin
        f_stat[0] = 0;
        f_stat[1] = 0;
        f_stat[2] = 1;
        f_stat[3] = 0;
    end
    else if(hlt)begin
        f_stat[0] = 0;
        f_stat[1] = 1;
        f_stat[2] = 0;
        f_stat[3] = 0;
    end
    else begin
        f_stat[0] = 1;
        f_stat[1] = 0;
        f_stat[2] = 0;
        f_stat[3] = 0;
    end
end


endmodule