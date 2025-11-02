`timescale 1ns/1ps 

module decode(clk,icode,rA,rB,reg_file0, reg_file1, reg_file2, reg_file3, reg_file4, reg_file5, reg_file6, reg_file7, reg_file8, reg_file9, reg_file10, reg_file11,
	reg_file12, reg_file13, reg_file14,valA,valB);
	input clk;
	input [3:0] icode;
	input [3:0] rA;
	input [3:0] rB;
	input [63:0] reg_file0, reg_file1, reg_file2, reg_file3, reg_file4, reg_file5, reg_file6, reg_file7, reg_file8, reg_file9, reg_file10, reg_file11,
	reg_file12, reg_file13, reg_file14;
   output reg [63:0] valA;
   output reg [63:0] valB;

reg [14:0] reg_mem[63:0];		 // 15 elements of 64 bits each

always @(*) 
begin
	reg_mem[0] = reg_file0;
	reg_mem[1] = reg_file1;
	reg_mem[2] = reg_file2;
	reg_mem[3] = reg_file3;
	reg_mem[4] = reg_file4;
	reg_mem[5] = reg_file5;
	reg_mem[6] = reg_file6;
	reg_mem[7] = reg_file7;
	reg_mem[8] = reg_file8;
	reg_mem[9] = reg_file9;
	reg_mem[10] = reg_file10;
	reg_mem[11] = reg_file11;
	reg_mem[12] = reg_file12;
	reg_mem[13] = reg_file13;
	reg_mem[14] = reg_file14;
end

always @(*)
    begin
        case(icode)
			4'h2: //cmovxx
			begin
				valA = reg_mem[rA];
				valB = 64'h0;
			end
			
			4'h3: //irmovq
			begin
				valB = reg_mem[rB];
			end
			
			4'h4: //rmmovq
			begin
				valA = reg_mem[rA];
				valB = reg_mem[rB];
			end
			
			4'h5: //mrmovq
			begin
				valA = reg_mem[rA];
				valB = reg_mem[rB];
			end
			
			4'h6: //OPq
			begin
				valA = reg_mem[rA];
				valB = reg_mem[rB];
			end
			
			4'h8: //call
			begin
				valB = reg_mem[4];
			end
			
			4'h9: //ret
			begin
				valA = reg_mem[4];
				valB = reg_mem[4];
			end
			
			4'hA: //pushq
			begin
				valA = reg_mem[4];
				valB = reg_mem[4];
			end
			
			4'hB: //popq
			begin
				valA = reg_mem[4];
				valB = reg_mem[4];
			end
        endcase
    end
endmodule
	