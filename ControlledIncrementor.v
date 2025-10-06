`timescale 1ns / 1ps

module ControlledIncrementor(
    input A,
    input [7:0] Z,
    output [7:0] Out
    );
	 
wire [7:0]w;
wire [7:0]Cin;

assign w =(A==1'b1)?1:0;

HalfAdder H(Z[0],w[0],Out[0],Cin[0]);

FullAdder F1(Z[1],w[1],Cin[0],Out[1],Cin[1]); 
FullAdder F2(Z[2],w[2],Cin[1],Out[2],Cin[2]);
FullAdder F3(Z[3],w[3],Cin[2],Out[3],Cin[3]);
FullAdder F4(Z[4],w[4],Cin[3],Out[4],Cin[4]);
FullAdder F5(Z[5],w[5],Cin[4],Out[5],Cin[5]);
FullAdder F6(Z[6],w[6],Cin[5],Out[6],Cin[6]);
FullAdder F7(Z[7],w[7],Cin[6],Out[7],Cin[7]);

endmodule  
