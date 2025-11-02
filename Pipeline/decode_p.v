module decode_p(
    input clk,
    input [3:0] D_stat, D_icode, D_ifun, D_rA, D_rB,
    input [63:0] D_valC, D_valP,
    //cnd??
    input [3:0] e_dstE,
    input [63:0] e_valE,

    input [3:0] M_dstE,
    input [63:0] M_valE,
    input [3:0] M_dstM,
    input [63:0] m_valM,

    input [3:0] W_dstM,
    input [63:0] W_valM,
    input [3:0] W_dstE,
    input [63:0] W_valE,

    input [63:0] reg_file0,
    input [63:0] reg_file1,
    input [63:0] reg_file2,
    input [63:0] reg_file3,
    input [63:0] reg_file4,
    input [63:0] reg_file5,
    input [63:0] reg_file6,
    input [63:0] reg_file7,
    input [63:0] reg_file8,
    input [63:0] reg_file9,
    input [63:0] reg_file10,
    input [63:0] reg_file11,
    input [63:0] reg_file12,
    input [63:0] reg_file13,
    input [63:0] reg_file14,

    output reg [3:0] d_stat, d_icode, d_ifun,
    output reg [63:0] d_valC, d_valA, d_valB,
    output reg [3:0] d_dstE, d_dstM, d_srcA, d_srcB
);
    reg [63:0] reg_mem [14:0];
    reg [63:0] d_rvalA, d_rvalB;

always @(*) begin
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

    case(D_icode)
        4'h2: //cmovxx
        begin
            d_rvalA = reg_mem[d_srcA];
            d_rvalB = 64'h0;
        end
        
        4'h3: //irmovq
        begin
            d_rvalB = reg_mem[d_srcB]; //CHECK
        end
        
        4'h4: //rmmovq
        begin
            d_rvalA = reg_mem[d_srcA];
            d_rvalB = reg_mem[d_srcB];
        end
        
        4'h5: //mrmovq
        begin
            d_rvalA = reg_mem[d_srcA]; //CHECK
            d_rvalB = reg_mem[d_srcB];
        end
        
        4'h6: //OPq
        begin
            d_rvalA = reg_mem[d_srcA];
            d_rvalB = reg_mem[d_srcB];
        end
        
        4'h8: //call
        begin
            d_rvalB = reg_mem[4];
        end
        
        4'h9: //ret
        begin
            d_rvalA = reg_mem[4];
            d_rvalB = reg_mem[4];
        end
        
        4'hA: //pushq
        begin
            d_rvalA = reg_mem[4];  //CHECK
            d_rvalB = reg_mem[4];
        end
        
        4'hB: //popq
        begin
            d_rvalA = reg_mem[4];
            d_rvalB = reg_mem[4];
        end
    endcase


    // // for d_srcA:
    //     //rrmovq, rmmovq, opq, pushq
    // if(((D_icode==4'h2)&&(D_ifun ==4'h0))||(D_icode==4'h4)||(D_icode==4'h6)||(D_icode==4'hA)) d_srcA = D_rA;
    //     //popq, ret
    // else if((D_icode==4'hB)||(D_icode==4'h9)) d_srcA = 4'h4;
    //     //Don't need register
    // else d_srcA = 4'hF;

    // // for d_srcB:
    //     //mrmovq, rmmovq, opq
    // if((D_icode==4'h5)||(D_icode==4'h4)||(D_icode==4'h6)) d_srcB = D_rB;
    //     //popq, ret, call, pushq
    // else if((D_icode==4'hB)||(D_icode==4'h9)||(D_icode==4'h8)||(D_icode==4'hA)) d_srcB = 4'h4;
    //     //Don't need register
    // else d_srcB = 4'hF;

    // // for d_dstE:
    //     //cmovXX, irmovq, opq
    // if((D_icode==4'h2)||(D_icode==4'h3)||(D_icode==4'h6)) d_dstE = D_rB; 
    //     //ret, call, push, pop
    // else if((D_icode==4'h8)||(D_icode==4'h9)||(D_icode==4'hA)||(D_icode==4'hB)) d_dstE = 4'h4; 
    //     //Don't need register
    // else d_dstE = 4'hF;

    // // for d_dstM:
    //     //pop, irmovq
    // if((D_icode==4'h3)||(D_icode==4'hA)) d_dstM = D_rA; 
    //     //Don't need register
    // else d_dstM = 4'hF;
end

always @(*) begin
     // for d_srcA:
        //rrmovq, rmmovq, opq, pushq
    if(((D_icode==4'h2)&&(D_ifun ==4'h0))||(D_icode==4'h4)||(D_icode==4'h6)||(D_icode==4'hA)) d_srcA = D_rA;
        //popq, ret
    else if((D_icode==4'hB)||(D_icode==4'h9)) d_srcA = 4'h4;
        //Don't need register
    else d_srcA = 4'hF;

    // for d_srcB:
        //mrmovq, rmmovq, opq
    if((D_icode==4'h5)||(D_icode==4'h4)||(D_icode==4'h6)) d_srcB = D_rB;
        //popq, ret, call, pushq
    else if((D_icode==4'hB)||(D_icode==4'h9)||(D_icode==4'h8)||(D_icode==4'hA)) d_srcB = 4'h4;
        //Don't need register
    else d_srcB = 4'hF;

    // for d_dstE:
        //cmovXX, irmovq, opq
    if((D_icode==4'h2)||(D_icode==4'h3)||(D_icode==4'h6)) d_dstE = D_rB; 
        //ret, call, push, pop
    else if((D_icode==4'h8)||(D_icode==4'h9)||(D_icode==4'hA)||(D_icode==4'hB)) d_dstE = 4'h4; 
        //Don't need register
    else d_dstE = 4'hF;

    // for d_dstM:
        //pop, irmovq
    if((D_icode==4'h3)||(D_icode==4'hA)) d_dstM = D_rA; 
        //Don't need register
    else d_dstM = 4'hF;
end

always@(*) begin
    d_valC = D_valC;
    d_stat = D_stat;
    d_icode = D_icode;
    d_ifun = D_ifun;
end

// for d_valA:
always @(*) begin
    if(D_icode == 4'h7|| D_icode == 4'h8) d_valA = D_valP;
    else if(d_srcA == e_dstE) d_valA = e_valE;
    else if(d_srcA == M_dstM) d_valA = m_valM;
    else if(d_srcA == M_dstE) d_valA = M_valE;
    else if(d_srcA == W_dstM) d_valA = W_valM;
    else if(d_srcA == W_dstE) d_valA = W_valE;
    else d_valA = d_rvalA;
end

// for d_valB:
always @(*) begin
    if(d_srcB == e_dstE) d_valB = e_valE;
    else if(d_srcB == M_dstM) d_valB = m_valM;
    else if(d_srcB == M_dstE) d_valB = M_valE;
    else if(d_srcB == W_dstM) d_valB = W_valM;
    else if(d_srcB == W_dstE) d_valB = W_valE;
    else d_valB = d_rvalB;
end

endmodule