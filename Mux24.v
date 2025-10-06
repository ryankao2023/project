`timescale 1ns / 1ps

module Mux24(

    input [22:0] A,
    input [22:0] B,
    input S,
    output reg [23:0] Out
    );
	 
always@(*)begin
if (S==1'b0)begin
Out <={1'b1,A[22:0]};
end else begin
Out<={1'b1,B[22:0]};
end
end


endmodule
