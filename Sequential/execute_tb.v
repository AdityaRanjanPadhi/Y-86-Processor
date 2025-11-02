`timescale 1ns/1ns

module execute_tb;

reg clk;
reg [3:0] icode, ifun;
reg [63:0] valA, valB, valC;
wire signed [63:0] valE;
wire cnd, zf, sf, of;

execute uut(
    .clk(clk),
    .icode(icode),
    .ifun(ifun),
    .valA(valA),
    .valB(valB),
    .valC(valC),
    .valE(valE),
    .cnd(cnd),
    .zf(zf),
    .sf(sf),
    .of(of)
);

initial begin
    clk = 0;
    icode = 4'h0;
    ifun = 4'h0;
    valA = 0;
    valB = 0;
    valC = 0;
    #10;
    $display("valE = %d, cnd = %b, zf = %b, sf = %b, of = %b	halt", valE, cnd, zf, sf, of);

    icode = 4'h6;
    ifun = 4'h0;
    valA = 10;
    valB = 20;
    valC = 0;
    #10;
    $display("valE = %d, cnd = %b, zf = %b, sf = %b, of = %b	op(sum)", valE, cnd, zf, sf, of);

    icode = 4'h2;
    ifun = 4'h0;
    valA = 10;
    valB = 20;
    valC = 0;
    #10;
    $display("valE = %d, cnd = %b, zf = %b, sf = %b, of = %b	rrmovq", valE, cnd, zf, sf, of);

    icode = 4'h2;
    ifun = 4'h1;
    valA = -10;
    valB = 20;
    valC = 0;
    #10;
    $display("valE = %d, cnd = %b, zf = %b, sf = %b, of = %b	cmovle", valE, cnd, zf, sf, of);

    icode = 4'h2;
    ifun = 4'h2;
    valA = -10;
    valB = 20;
    valC = 0;
    #10;
    $display("valE = %d, cnd = %b, zf = %b, sf = %b, of = %b	cmovl", valE, cnd, zf, sf, of);

    icode = 4'h2;
    ifun = 4'h3;
    valA = 0;
    valB = 20;
    valC = 0;
    #10;
    $display("valE = %d, cnd = %b, zf = %b, sf = %b, of = %b	cmove", valE, cnd, zf, sf, of);

    icode = 4'h2;
    ifun = 4'h4;
    valA = 0;
    valB = 20;
    valC = 0;
    #10;
    $display("valE = %d, cnd = %b, zf = %b, sf = %b, of = %b	cmovne", valE, cnd, zf, sf, of);
	 
	 icode = 4'h9;
    ifun = 4'h0;
    valA = 0;
    valB = 20;
    valC = 0;
    #10;
    $display("valE = %d, cnd = %b, zf = %b, sf = %b, of = %b	ret", valE, cnd, zf, sf, of);

end 

endmodule
