module pipe_control(
    input [3:0] D_icode, d_srcA, d_srcB,E_icode, E_dstM, M_icode, m_stat, W_stat,
    input e_cnd,
    output reg F_stall, D_stall, D_bubble, E_bubble, set_cc, M_bubble, W_stall
);

initial begin
    F_stall = 0;
    D_stall = 0;
    D_bubble = 0;
    E_bubble = 0;
    set_cc = 0;
    M_bubble = 0;
    W_stall = 0;
end

//F_stall
// # Conditions for a load/use hazard
// E_icode in { IMRMOVQ, IPOPQ } &&
// E_dstM in { d_srcA, d_srcB } ||
// # Stalling at fetch while ret passes through pipeline
// IRET in { D_icode, E_icode, M_icode };
always @(*) begin
    F_stall = (((E_icode==4'h5 || E_icode==4'hB) && (E_dstM==d_srcA || E_dstM==d_srcB))
                || (D_icode==4'h9 || E_icode==4'h9 || M_icode==4'h9))? 1'b1:1'b0;
end
//D_stall
// # Conditions for a load/use hazard
// E_icode in { IMRMOVQ, IPOPQ } &&
// E_dstM in { d_srcA, d_srcB };
always @(*) begin
    D_stall = ((E_icode==4'h5 || E_icode==4'hB) && (E_dstM==d_srcA || E_dstM==d_srcB))?1'b1:1'b0;
end
//D_bubble
// # Mispredicted branch
// (E_icode == IJXX && !e_Cnd) ||
// # Stalling at fetch while ret passes through pipeline
// # but not condition for a load/use hazard
// !(E_icode in { IMRMOVQ, IPOPQ } && E_dstM in { d_srcA, d_srcB }) &&
// IRET in { D_icode, E_icode, M_icode };
always @(*) begin
    D_bubble = ((E_icode==4'h7 && !e_cnd)||(!((E_icode==4'h5 || E_icode==4'hB) && (E_dstM==d_srcA || E_dstM==d_srcB))
                && (D_icode==4'h9 || E_icode==4'h9 || M_icode==4'h9)))?1'b1:1'b0;
end
//E_bubble
// # Mispredicted branch
// (E_icode == IJXX && !e_Cnd) ||
// # Conditions for a load/use hazard
// E_icode in { IMRMOVQ, IPOPQ } &&
// E_dstM in { d_srcA, d_srcB};
always @(*) begin
    E_bubble = ((E_icode==4'h7 && !e_cnd)||((E_icode==4'h5 || E_icode==4'hB) && (E_dstM==d_srcA || E_dstM==d_srcB)))?1'b1:1'b0;
end
//set_cc
// E_icode == IOPQ &&
// # State changes only during normal operation
// !m_stat in { SADR, SINS, SHLT } && !W_stat in { SADR, SINS, SHLT };
always @(*) begin
    set_cc = (E_icode==4'h6 && !m_stat[1] && !m_stat[2] && !m_stat[3] && !W_stat[1] && !W_stat[2] && !W_stat[3])?1'b1:1'b0;
end
// M_bubble
// # Start injecting bubbles as soon as exception passes through memory stage
// bool M_bubble = m_stat in { SADR, SINS, SHLT } || W_stat in { SADR, SINS, SHLT };
always @(*) begin
    M_bubble = (m_stat[1] || m_stat[2] || m_stat[3] || W_stat[1] || W_stat[2] || W_stat[3])?1'b1:1'b0;
end
//W_stall
//  W_stall = W_stat in { SADR, SINS, SHLT };
always @(*) begin
    W_stall = (W_stat[1] || W_stat[2] || W_stat[3])?1'b1:1'b0;
end
endmodule