`timescale 1ns / 1ns
module Complement2s(
    input [7:0] A,
    output [7:0] Out
    );
	 
wire [7:0]w;
Mux M0(1'b1,1'b0,A[0],w[0]);
Mux M1(1'b1,1'b0,A[1],w[1]);
Mux M2(1'b1,1'b0,A[2],w[2]);
Mux M3(1'b1,1'b0,A[3],w[3]);
Mux M4(1'b1,1'b0,A[4],w[4]); 
Mux M5(1'b1,1'b0,A[5],w[5]);
Mux M6(1'b1,1'b0,A[6],w[6]);
Mux M7(1'b1,1'b0,A[7],w[7]);

wire [7:0]c;
HalfAdder H1(w[0],1'b1,Out[0],c[0]);

FullAdder F1(w[1],1'b0,c[0],Out[1],c[1]);
FullAdder F2(w[2],1'b0,c[1],Out[2],c[2]);
FullAdder F3(w[3],1'b0,c[2],Out[3],c[3]);
FullAdder F4(w[4],1'b0,c[3],Out[4],c[4]);
FullAdder F5(w[5],1'b0,c[4],Out[5],c[5]);
FullAdder F6(w[6],1'b0,c[5],Out[6],c[6]);
FullAdder F7(w[7],1'b0,c[6],Out[7],c[7]);
	
endmodule
