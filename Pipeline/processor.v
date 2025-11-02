`include "fetch_pc_p.v"
`include "decode_p.v"
`include "execute_p.v"
`include "memory_p.v"
`include "wb_p.v"
`include "fetch_reg.v"
`include "decode_reg.v"
`include "execute_reg.v"
`include "memory_reg.v"
`include "wb_reg.v"

module proc_pipe();

reg clk;
reg [63:0] F_PC_pred;
reg [63:0] reg_file [0:14];

wire [63:0] f_PC_pred;

wire [3:0] f_icode, f_ifun, f_rA, f_rB, f_stat;
wire [63:0] f_valC, f_valP, PC_pred, f_pc;
wire instr_valid, imem_error;

wire [3:0] D_stat;
wire [3:0] D_icode;
wire [3:0] D_ifun;
wire [3:0] D_rA;
wire [3:0] D_rB;
wire [63:0] D_valC;
wire [63:0] D_valP;

wire [3:0] d_stat, d_icode, d_ifun, d_dstE, d_dstM, d_srcA, d_srcB;
wire [63:0] d_valC, d_valA, d_valB;

wire [3:0] E_stat, E_icode, E_ifun, E_dstE, E_dstM, E_srcA, E_srcB;
wire [63:0] E_valC, E_valA, E_valB;

wire [3:0] e_stat, e_icode;
wire [63:0] e_valE,e_valA;
wire [3:0] e_dstE, e_dstM;
wire e_cnd,zf,sf,of;

wire [3:0] M_stat, M_icode;
wire [63:0] M_valE, M_valA;
wire [3:0]  M_dstE, M_dstM;
wire M_cnd;

wire [3:0] m_stat, m_icode;
wire [63:0] m_valE, m_valM;
wire [3:0] m_dstE, m_dstM;

wire [3:0] W_stat, W_icode;
wire [63:0] W_valE, W_valM;
wire [3:0] W_dstE, W_dstM;

wire [63:0] reg_mem [0:14];

// always @(*) begin
//     F_PC_pred <= PC_pred;
// end

always @(*) begin
    F_PC_pred = f_PC_pred;
end

fetch_reg fr(clk,PC_pred,f_PC_pred);
fetch_pc_p fpc1 (
    .clk(clk),
    .M_icode(M_icode),
    .M_cnd(M_cnd),
    .M_valA(M_valA),
    .W_icode(W_icode),
    .W_valM(W_valM),
    .F_PC_pred(F_PC_pred),
    .f_icode(f_icode),
    .f_ifun(f_ifun),
    .f_pc(f_pc),
    .f_rA(f_rA),
    .f_rB(f_rB),
    .f_valC(f_valC),
    .f_valP(f_valP),
    .PC_pred(PC_pred),
    .instr_valid(instr_valid),
    .imem_error(imem_error),
    .f_stat(f_stat)
);
decode_reg dr(clk, f_stat, f_icode, f_ifun, f_rA, f_rB, f_valC, f_valP, D_stat, D_icode, D_ifun, D_rA, D_rB, D_valC, D_valP);
decode_p d1(
    .clk(clk),
    .D_stat(D_stat),
    .D_icode(D_icode),
    .D_ifun(D_ifun),
    .D_rA(D_rA),
    .D_rB(D_rB),
    .D_valC(D_valC),
    .D_valP(D_valP),
    .e_dstE(e_dstE),
    .e_valE(e_valE),
    .M_dstE(M_dstE),
    .M_valE(M_valE),
    .M_dstM(M_dstM),
    .m_valM(m_valM),
    .W_dstM(W_dstM),
    .W_valM(W_valM),
    .W_dstE(W_dstE),
    .W_valE(W_valE),
    .reg_file0(reg_file[0]),
    .reg_file1(reg_file[1]),
    .reg_file2(reg_file[2]),
    .reg_file3(reg_file[3]),
    .reg_file4(reg_file[4]),
    .reg_file5(reg_file[5]),
    .reg_file6(reg_file[6]),
    .reg_file7(reg_file[7]),
    .reg_file8(reg_file[8]),
    .reg_file9(reg_file[9]),
    .reg_file10(reg_file[10]),
    .reg_file11(reg_file[11]),
    .reg_file12(reg_file[12]),
    .reg_file13(reg_file[13]),
    .reg_file14(reg_file[14]),
    .d_stat(d_stat),
    .d_icode(d_icode),
    .d_ifun(d_ifun),
    .d_valC(d_valC),
    .d_valA(d_valA),
    .d_valB(d_valB),
    .d_dstE(d_dstE),
    .d_dstM(d_dstM),
    .d_srcA(d_srcA),
    .d_srcB(d_srcB)
);
execute_reg er(
    .clk(clk),
    .d_stat(d_stat), .d_icode(d_icode), .d_ifun(d_ifun),
    .d_dstE(d_dstE), .d_dstM(d_dstM), .d_srcA(d_srcA), .d_srcB(d_srcB),
    .d_valC(d_valC), .d_valA(d_valA), .d_valB(d_valB),
    .E_stat(E_stat), .E_icode(E_icode), .E_ifun(E_ifun),
    .E_dstE(E_dstE), .E_dstM(E_dstM), .E_srcA(E_srcA), .E_srcB(E_srcB),
    .E_valC(E_valC), .E_valA(E_valA), .E_valB(E_valB)
  );
execute_p ep1(
    .clk(clk),
    .E_stat(E_stat),
    .E_icode(E_icode),
    .E_ifun(E_ifun),
    .E_dstE(E_dstE),
    .E_dstM(E_dstM),
    .E_valC(E_valC),
    .E_valA(E_valA),
    .E_valB(E_valB),
    .e_stat(e_stat),
    .e_icode(e_icode),
    .e_dstE(e_dstE),
    .e_dstM(e_dstM),
    .e_valE(e_valE),
    .e_valA(e_valA),
    .e_cnd(e_cnd),
    .zf(zf),
    .sf(sf),
    .of(of)
);
memory_reg mr(
  .clk(clk), .e_stat(e_stat), .e_icode(e_icode), .e_cnd(e_cnd),
  .e_valE(e_valE), .e_valA(e_valA), .e_dstE(e_dstE), .e_dstM(e_dstM),
  .M_stat(M_stat), .M_icode(M_icode), .M_cnd(M_cnd), .M_valE(M_valE),
  .M_valA(M_valA), .M_dstE(M_dstE), .M_dstM(M_dstM)
);
memory_p mp1(
    .clk(clk),
    .M_stat(M_stat),
    .M_icode(M_icode),
    .M_valE(M_valE),
    .M_valA(M_valA),
    .M_dstE(M_dstE),
    .M_dstM(M_dstM),
    .m_stat(m_stat),
    .m_icode(m_icode),
    .m_valE(m_valE),
    .m_valM(m_valM),
    .m_dstE(m_dstE),
    .m_dstM(m_dstM)
);
wb_reg wbr(
  .clk(clk), .m_stat(m_stat), .m_icode(m_icode), .m_valE(m_valE),
  .m_valM(m_valM), .m_dstE(m_dstE), .m_dstM(m_dstM), .W_stat(W_stat),
  .W_icode(W_icode), .W_valE(W_valE), .W_valM(W_valM), .W_dstE(W_dstE),
  .W_dstM(W_dstM)
);
wb_p wbp1 (
    .clk(clk),
    .W_icode(W_icode),
    .W_valE(W_valE),
    .W_valM(W_valM),
    .W_dstE(W_dstE),
    .W_dstM(W_dstM),
    .reg_file0(reg_mem[0]),
    .reg_file1(reg_mem[1]),
    .reg_file2(reg_mem[2]),
    .reg_file3(reg_mem[3]),
    .reg_file4(reg_mem[4]),
    .reg_file5(reg_mem[5]),
    .reg_file6(reg_mem[6]),
    .reg_file7(reg_mem[7]),
    .reg_file8(reg_mem[8]),
    .reg_file9(reg_mem[9]),
    .reg_file10(reg_mem[10]),
    .reg_file11(reg_mem[11]),
    .reg_file12(reg_mem[12]),
    .reg_file13(reg_mem[13]),
    .reg_file14(reg_mem[14])
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    F_PC_pred=64'd0;
    #10
    #10
    #10
    #10
    #10
    #10
    #10
    #10
    #10
    #10
    #10
    #10
    #10
    #10
    #10
    #10
    $finish;
end
initial begin
	$monitor("clk=%d PC = %d f_icode=%d f_ifun=%d f_rA=%d f_rB=%d,f_valC=%d,f_valP=%d, PC_pred=%d, \n D_icode=%0d, E_icode=%0d, M_icode=%0d, W_icode=%0d, W_valE=%d\n reg0=%0d, reg1=%0d, reg2=%0d, reg3=%0d, reg4=%0d, reg5=%0d, reg6=%0d, reg7=%0d, reg8=%0d, reg9=%0d, reg10=%0d, reg11=%0d, reg12=%0d, reg13=%0d, reg14=%0d\n ",
    // d_dstE=%d, d_valA=%d,d_valB=%d\n
                clk,f_pc,f_icode,f_ifun,f_rA,f_rB,f_valC,f_valP, PC_pred,D_icode, E_icode, M_icode, W_icode, W_valE,
                reg_file[0], reg_file[1], reg_file[2], reg_file[3], reg_file[4], reg_file[5], reg_file[6], reg_file[7], reg_file[8], reg_file[9], reg_file[10], reg_file[11], reg_file[12], reg_file[13], reg_file[14]
                // d_dstE, d_valA, d_valB
                );
end
always @(*) begin
    reg_file[0] = reg_mem[0];
    reg_file[1] = reg_mem[1];
    reg_file[2] = reg_mem[2];
    reg_file[3] = reg_mem[3];
    reg_file[4] = reg_mem[4];
    reg_file[5] = reg_mem[5];
    reg_file[6] = reg_mem[6];
    reg_file[7] = reg_mem[7];
    reg_file[8] = reg_mem[8];
    reg_file[9] = reg_mem[9];
    reg_file[10] = reg_mem[10];
    reg_file[11] = reg_mem[11];
    reg_file[12] = reg_mem[12];
    reg_file[13] = reg_mem[13];
    reg_file[14] = reg_mem[14];
end
endmodule