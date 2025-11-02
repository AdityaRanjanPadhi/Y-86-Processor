
module decode_p_tb;

    // Inputs
    reg clk;
    reg [3:0] D_stat, D_icode, D_ifun, D_rA, D_rB;
    reg [63:0] D_valC, D_valP, e_valE, M_valE, m_valM, W_valM, W_valE;
    reg [3:0] e_dstE, M_dstE, M_dstM, W_dstM, W_dstE;
    reg [63:0] reg_file0, reg_file1, reg_file2, reg_file3, reg_file4, reg_file5, reg_file6, reg_file7, reg_file8, reg_file9, reg_file10, reg_file11, reg_file12, reg_file13, reg_file14;

    // Outputs
    wire [3:0] d_stat, d_icode, d_ifun, d_dstE, d_dstM, d_srcA, d_srcB;
    wire [63:0] d_valC, d_valA, d_valB;

    // Instantiate the module
    decode_p dut(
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
        .reg_file0(reg_file0),
        .reg_file1(reg_file1),
        .reg_file2(reg_file2),
        .reg_file3(reg_file3),
        .reg_file4(reg_file4),
        .reg_file5(reg_file5),
        .reg_file6(reg_file6),
        .reg_file7(reg_file7),
        .reg_file8(reg_file8),
        .reg_file9(reg_file9),
        .reg_file10(reg_file10),
        .reg_file11(reg_file11),
        .reg_file12(reg_file12),
        .reg_file13(reg_file13),
        .reg_file14(reg_file14),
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

    initial begin
        reg_file0 = 10;
        reg_file1 = 11;
        reg_file2 = 12;
        reg_file3 = 13;
        reg_file4 = 14;
        reg_file5 = 15;
        reg_file6 = 16;
        reg_file7 = 17;
        reg_file8 = 18;
        reg_file9 = 19;
        reg_file10 = 110;
        reg_file11 = 111;
        reg_file12 = 112;
        reg_file13 = 113;
        reg_file14 = 114;    
    end

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end 

    initial begin
        // without data forwarding
        D_icode=4'h2;
        D_ifun=4'h0;
        D_rA = 2;
        D_rB = 4;
        #10
        // data forwarding for valA
        // d_srcA = 2
        e_dstE = 2;
        e_valE = 25;
        #10
        // data forwarding for valB
        // d_srcA = 4
        e_dstE = 4;
        D_icode=4'h5;
        e_valE = 25;
        #10
        // data forwarding for valB
        // with priority checking
        // d_srcA = 4
        e_dstE = 4;
        D_icode=4'h5;
        e_valE = 25;
        M_dstM = 4;
        m_valM = 250;
        #10
        $finish;

    end

    initial begin
        $monitor("clk=%d, icode=%d, ifun=%d, valP=%d, rA=%d, rB=%d, srcA=%d, srcB=%d, dstE=%d, dstM=%d, valP=%d, e_dstE=%d, e_valE=%d, M_dstM=%d, m_valM=%d, valA=%d, valB=%d \n", 
                    clk, D_icode, D_ifun, D_valP, D_rA, D_rB, d_srcA, d_srcB, d_dstE, d_dstM, D_valP, e_dstE, e_valE,M_dstM, m_valM, d_valA, d_valB);
    end

endmodule