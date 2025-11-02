module fetch_pc_p_tb;

reg clk;
reg [3:0] M_icode, W_icode;
reg M_cnd;
reg [63:0] M_valA, W_valM, F_PC_pred;

wire [3:0] f_icode, f_ifun, f_rA, f_rB, f_stat;
wire [63:0] f_valC, f_valP, PC_pred, f_pc;
wire instr_valid, imem_error;

fetch_pc_p dut (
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

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    F_PC_pred=64'd0;
    M_icode = 4'd1;
    W_icode = 4'd2;
    M_cnd = 0;
    // this should set f_PC to F_PC_pred
    #10
    F_PC_pred = PC_pred;
    #10
    F_PC_pred = PC_pred;
    #10
    F_PC_pred = PC_pred;
    #10
    F_PC_pred = PC_pred;
    #10
    F_PC_pred = PC_pred;
    #10
    F_PC_pred = PC_pred;
    #10
    M_icode = 4'd7;
    M_valA = 64'd52; // should be the new PC
    F_PC_pred = PC_pred;
    #10
    M_icode = 4'd2;
    F_PC_pred = PC_pred;
    #10
    $finish;
end

initial begin
	$monitor("clk=%d PC = %d f_icode=%d f_ifun=%d f_rA=%d f_rB=%d,f_valC=%d,f_valP=%d, PC_pred=%d\n",clk,f_pc,f_icode,f_ifun,f_rA,f_rB,f_valC,f_valP, PC_pred);
end

endmodule