`timescale 1ns/10ps

module ALU (Output,A,B,S,Carry);
    input [63:0] A;
    input [63:0] B;
    input [1:0] S;
    output Carry;
    output [63:0] Output;
    wire [63:0] add;
    wire [63:0] subb;
    wire [63:0] sub;
    wire [63:0] andd;
    wire [63:0] xorr;
    wire zero,one;

        xor inst1(zero,A[1],A[1]);
        not inst2(one,zero);
        Not_64 inst3(subb[63:0],B[63:0]);
        Adder_64 inst4(add[63:0],Carry,A[63:0],B[63:0],zero);
        Adder_64 inst5(sub[63:0],Carry,A[63:0],subb[63:0],one);
        And_64 inst6(andd[63:0],A[63:0],B[63:0]);
        Xor_64 inst7(xorr[63:0],A[63:0],B[63:0]);

        Mux64_4 inst8(Output[63:0],add[63:0],sub[63:0],andd[63:0],xorr[63:0],S[1:0]);
endmodule



module Not_8 (Output,A);
    input [7:0] A;
    output [7:0] Output;
        not inst1(Output[0],A[0]);
        not inst2(Output[1],A[1]);
        not inst3(Output[2],A[2]);
        not inst4(Output[3],A[3]);
        not inst5(Output[4],A[4]);
        not inst6(Output[5],A[5]);
        not inst7(Output[6],A[6]);
        not inst8(Output[7],A[7]);
endmodule

module Not_64 (C,A);
    input [63:0] A;
    output [63:0] C;
        Not_8 inst1(C[7:0],A[7:0]);
        Not_8 inst2(C[15:8],A[15:8]);
        Not_8 inst3(C[23:16],A[23:16]);
        Not_8 inst4(C[31:24],A[31:24]);
        Not_8 inst5(C[39:32],A[39:32]);
        Not_8 inst6(C[47:40],A[47:40]);
        Not_8 inst7(C[55:48],A[55:48]);
        Not_8 inst8(C[63:56],A[63:56]);
endmodule

module Or_8 (C, A, B);
    input [7:0] A;
    input [7:0] B;
    output [7:0] C;
        or inst1(C[0],A[0],B[0]);
        or inst2(C[1],A[1],B[1]);
        or inst3(C[2],A[2],B[2]);
        or inst4(C[3],A[3],B[3]);
        or inst5(C[4],A[4],B[4]);
        or inst6(C[5],A[5],B[5]);
        or inst7(C[6],A[6],B[6]);
        or inst8(C[7],A[7],B[7]);
endmodule

module Or_64 (C, A, B);
    input [63:0] A;
    input [63:0] B;
    output [63:0] C;
        Or_8 inst1(C[7:0],A[7:0],B[7:0]);
        Or_8 inst2(C[15:8],A[15:8],B[15:8]);
        Or_8 inst3(C[23:16],A[23:16],B[23:16]);
        Or_8 inst4(C[31:24],A[31:24],B[31:24]);
        Or_8 inst5(C[39:32],A[39:32],B[39:32]);
        Or_8 inst6(C[47:40],A[47:40],B[47:40]);
        Or_8 inst7(C[55:48],A[55:48],B[55:48]);
        Or_8 inst8(C[63:56],A[63:56],B[63:56]);
endmodule

module And_8 (C, A, B);
    input [7:0] A;
    input [7:0] B;
    output [7:0] C;
        and inst1(C[0],A[0],B[0]);
        and inst2(C[1],A[1],B[1]);
        and inst3(C[2],A[2],B[2]);
        and inst4(C[3],A[3],B[3]);
        and inst5(C[4],A[4],B[4]);
        and inst6(C[5],A[5],B[5]);
        and inst7(C[6],A[6],B[6]);
        and inst8(C[7],A[7],B[7]);
endmodule

module And_64 (C, A, B);
    input [63:0] A;
    input [63:0] B;
    output [63:0] C;
        And_8 inst1(C[7:0],A[7:0],B[7:0]);
        And_8 inst2(C[15:8],A[15:8],B[15:8]);
        And_8 inst3(C[23:16],A[23:16],B[23:16]);
        And_8 inst4(C[31:24],A[31:24],B[31:24]);
        And_8 inst5(C[39:32],A[39:32],B[39:32]);
        And_8 inst6(C[47:40],A[47:40],B[47:40]);
        And_8 inst7(C[55:48],A[55:48],B[55:48]);
        And_8 inst8(C[63:56],A[63:56],B[63:56]);
endmodule

module Half_Adder (Sum,Carry,A,B);
    input A,B;
    output Sum,Carry;
        xor inst1(Sum,A,B);
        and inst2(Carry,A,B);
endmodule

module Full_Adder (Sum,Carry,A,B,CI);
    input A,B,CI;
    output Sum,Carry;
    wire s1,s2,s3;
        Half_Adder inst1(s1,s2,A,B);
        Half_Adder inst2(Sum,s3,CI,s1);
        or inst3(Carry,s2,s3);
endmodule

module Adder_8 (Sum, Carry, A, B, CI);
    input [7:0] A;
    input [7:0] B;
    input CI;
    output [7:0] Sum;
    output Carry;
    wire s1,s2,s3,s4,s5,s6,s7;
        Full_Adder inst1(Sum[0],s1,A[0],B[0],CI);
        Full_Adder inst2(Sum[1],s2,A[1],B[1],s1);
        Full_Adder inst3(Sum[2],s3,A[2],B[2],s2);
        Full_Adder inst4(Sum[3],s4,A[3],B[3],s3);
        Full_Adder inst5(Sum[4],s5,A[4],B[4],s4);
        Full_Adder inst6(Sum[5],s6,A[5],B[5],s5);
        Full_Adder inst7(Sum[6],s7,A[6],B[6],s6);
        Full_Adder inst8(Sum[7],Carry,A[7],B[7],s7);
endmodule

module Adder_64 (Sum, Carry, A, B, CI);
    input [63:0] A;
    input [63:0] B;
    input CI;
    output [63:0] Sum;
    output Carry;
    wire s1,s2,s3,s4,s5,s6,s7;
        Adder_8 inst1(Sum[7:0],s1,A[7:0],B[7:0],CI);
        Adder_8 inst2(Sum[15:8],s2,A[15:8],B[15:8],s1);
        Adder_8 inst3(Sum[23:16],s3,A[23:16],B[23:16],s2);
        Adder_8 inst4(Sum[31:24],s4,A[31:24],B[31:24],s3);
        Adder_8 inst5(Sum[39:32],s5,A[39:32],B[39:32],s4);
        Adder_8 inst6(Sum[47:40],s6,A[47:40],B[47:40],s5);
        Adder_8 inst7(Sum[55:48],s7,A[55:48],B[55:48],s6);
        Adder_8 inst8(Sum[63:56],Carry,A[63:56],B[63:56],s7);
endmodule


module Xor_8 (C, A, B);
    input [7:0] A;
    input [7:0] B;
    output [7:0] C;
        xor inst1(C[0],A[0],B[0]);
        xor inst2(C[1],A[1],B[1]);
        xor inst3(C[2],A[2],B[2]);
        xor inst4(C[3],A[3],B[3]);
        xor inst5(C[4],A[4],B[4]);
        xor inst6(C[5],A[5],B[5]);
        xor inst7(C[6],A[6],B[6]);
        xor inst8(C[7],A[7],B[7]);
endmodule

module Xor_64 (C, A, B);
    input [63:0] A;
    input [63:0] B;
    output [63:0] C;
        Xor_8 inst1(C[7:0],A[7:0],B[7:0]);
        Xor_8 inst2(C[15:8],A[15:8],B[15:8]);
        Xor_8 inst3(C[23:16],A[23:16],B[23:16]);
        Xor_8 inst4(C[31:24],A[31:24],B[31:24]);
        Xor_8 inst5(C[39:32],A[39:32],B[39:32]);
        Xor_8 inst6(C[47:40],A[47:40],B[47:40]);
        Xor_8 inst7(C[55:48],A[55:48],B[55:48]);
        Xor_8 inst8(C[63:56],A[63:56],B[63:56]);
endmodule

module Mux_2 (Output,A,B,S);
    input A,B;
    input S;
    output Output;
    wire s1,s2,NS;
        not inst1(NS,S);
        and inst2(s1,NS,A);
        and inst3(s2,S,B);
        or inst4(Output,s1,s2);
endmodule

module Mux_4 (Output,A,B,C,D,S);
    input A,B,C,D;
    input [1:0] S;
    output Output;
    wire s1,s2;
        Mux_2 inst1(s1,A,B,S[0]);
        Mux_2 inst2(s2,C,D,S[0]);
        Mux_2 inst3(Output,s1,s2,S[1]);
endmodule

module Mux8_4 (Output,A,B,C,D,S);
    input [7:0] A;
    input [7:0] B;
    input [7:0] C;
    input [7:0] D;
    input [1:0] S;
    output [7:0] Output;
        Mux_4 inst1(Output[0],A[0],B[0],C[0],D[0],S);
        Mux_4 inst2(Output[1],A[1],B[1],C[1],D[1],S[1:0]);
        Mux_4 inst3(Output[2],A[2],B[2],C[2],D[2],S[1:0]);
        Mux_4 inst4(Output[3],A[3],B[3],C[3],D[3],S[1:0]);
        Mux_4 inst5(Output[4],A[4],B[4],C[4],D[4],S[1:0]);
        Mux_4 inst6(Output[5],A[5],B[5],C[5],D[5],S[1:0]);
        Mux_4 inst7(Output[6],A[6],B[6],C[6],D[6],S[1:0]);
        Mux_4 inst8(Output[7],A[7],B[7],C[7],D[7],S[1:0]);
endmodule

module Mux64_4 (Output,A,B,C,D,S);
    input [63:0] A;
    input [63:0] B;
    input [63:0] C;
    input [63:0] D;
    input [1:0] S;
    output [63:0] Output;
        Mux8_4 inst1(Output[7:0],A[7:0],B[7:0],C[7:0],D[7:0],S[1:0]);
        Mux8_4 inst2(Output[15:8],A[15:8],B[15:8],C[15:8],D[15:8],S[1:0]);
        Mux8_4 inst3(Output[23:16],A[23:16],B[23:16],C[23:16],D[23:16],S[1:0]);
        Mux8_4 inst4(Output[31:24],A[31:24],B[31:24],C[31:24],D[31:24],S[1:0]);
        Mux8_4 inst5(Output[39:32],A[39:32],B[39:32],C[39:32],D[39:32],S[1:0]);
        Mux8_4 inst6(Output[47:40],A[47:40],B[47:40],C[47:40],D[47:40],S[1:0]);
        Mux8_4 inst7(Output[55:48],A[55:48],B[55:48],C[55:48],D[55:48],S[1:0]);
        Mux8_4 inst8(Output[63:56],A[63:56],B[63:56],C[63:56],D[63:56],S[1:0]);
endmodule
