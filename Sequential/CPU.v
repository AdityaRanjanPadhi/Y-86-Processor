//CPU

`timescale 1ns / 1ps

`include "fetch.v"
`include "execute.v"
`include "decode.v"
`include "memory.v"
`include "pc_update.v"
`include "write_back.v"

module CPU();
	reg clk;
	reg [63:0] PC;
	reg [63:0] reg_file [0:14];
      wire [63:0] reg_mem0, reg_mem1, reg_mem2, reg_mem3, reg_mem4, reg_mem5, reg_mem6, reg_mem7, reg_mem8, reg_mem9, reg_mem10, reg_mem11, reg_mem12, reg_mem13, reg_mem14;
	wire [3:0] icode, ifun, rA, rB;
	wire [63:0] valA, valB, valC, valE, valM, valP, PC_new;
	wire zf, sf, of, cnd, hlt, inst_valid, imem_error, dmem_error;
	reg [3:0] stat; // for stat codes

    fetch fetch(clk, PC, icode, ifun, rA, rB,  valC, valP, instr_valid, imem_error, hlt);

    decode decode(clk,icode,rA,rB,reg_file[0], reg_file[1], reg_file[2], reg_file[3], reg_file[4], reg_file[5], reg_file[6], reg_file[7], 
					reg_file[8], reg_file[9], reg_file[10], reg_file[11], reg_file[12], reg_file[13], reg_file[14],valA,valB);

    execute execute(clk,icode,ifun, valA,valB,valC, valE, cnd,zf,sf,of);

    memory memory(clk, icode, valA, valP, valE, valM);

    write_back write_back(clk,icode,rA,rB,valE,valM,reg_mem0, reg_mem1, reg_mem2, reg_mem3, reg_mem4, reg_mem5, reg_mem6, reg_mem7, reg_mem8, reg_mem9, reg_mem10, reg_mem11,
	reg_mem12, reg_mem13, reg_mem14);

    pc_update pc_update(clk, icode, cnd, valC, valM, valP, PC_new);

    always@(*) begin
       reg_file[0] = reg_mem0;
       reg_file[1] = reg_mem1;
       reg_file[2] = reg_mem2;
       reg_file[3] = reg_mem3;
       reg_file[4] = reg_mem4;
       reg_file[5] = reg_mem5;
       reg_file[6] = reg_mem6;
       reg_file[7] = reg_mem7;
       reg_file[8] = reg_mem8;
       reg_file[9] = reg_mem9;
       reg_file[10] = reg_mem10;
       reg_file[11] = reg_mem11;
       reg_file[12] = reg_mem12;
       reg_file[13] = reg_mem13;
       reg_file[14] = reg_mem14;
     end
	
	// //output of write-back to input of decode
	// integer i;
	// always@(*) begin
	// 	for(i=0;i<15;i=i+1) begin
	// 		reg_file[i] = reg_mem[i];
	// 	end
	// end
	
	// Clock generator
	always begin
	 #5 clk = ~clk;
     	 $monitor("clk=%0d  PC=%0d  icode=%d  ifun=%d  rA=%d  rB=%0d  valC=%0d  valP=%0d  imem_error=%0d, halt=%0d, 0=%0d  1=%0d  2=%0d  3=%0d  4=%0d  5=%0d  6=%0d  7=%0d  8=%0d  9=%0d  10=%0d  11=%0d  12=%0d  13=%0d  14=%0d valA=%0d, valB=%0d", clk, PC, icode, ifun, rA, rB, valC, valP, imem_error, hlt, reg_file[0], reg_file[1], reg_file[2], reg_file[3], reg_file[4], reg_file[5], reg_file[6], reg_file[7], reg_file[8], reg_file[9], reg_file[10], reg_file[11], reg_file[12], reg_file[13], reg_file[14], valA, valB);
	end

	//updating PC
	always@(*) begin
	 PC = PC_new;
	end
	
	//setting stat codes
	always @(*) begin
		stat = 4'b0;
		if (imem_error||dmem_error) begin stat[1]=1;$finish; end //SADR
		else if (!instr_valid) begin stat[2]=1;$finish; end//SINS
		else if (hlt) begin stat[3]=1;$finish; end//SHLT
		else stat[0] = 1;//SAOK
	end


	
	initial begin
		clk=0;
		PC = 64'd0;
	end

endmodule
