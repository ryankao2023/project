`timescale 1ns / 1ps
module Mux_8(
    input [7:0] A,
    input [7:0] B,
    input C,
    output [7:0] Out
    );
	 
Mux M0(A[0],B[0],C,Out[0]);
Mux M1(A[1],B[1],C,Out[1]);
Mux M2(A[2],B[2],C,Out[2]);
Mux M3(A[3],B[3],C,Out[3]);
Mux M4(A[4],B[4],C,Out[4]);
Mux M5(A[5],B[5],C,Out[5]);
Mux M6(A[6],B[6],C,Out[6]);
Mux M7(A[7],B[7],C,Out[7]);


endmodule
