module inexact_mantissa_24bit(
    input [23:0] A,
    input [23:0] B,
    output [23:0] out,
    output cout
    );
wire cin ;
wire s1 ;
wire [15:0]carry;
assign out[0] = A[0] | B[0]	;
assign out[1] = A[1] ^ B[1]	;
assign out[2] = A[2] | B[2]	;
assign out[3] = A[3] ^ B[3]	;
assign out[4] = A[4] | B[4]	;
assign out[5] = A[5] ^ B[5]	;
assign out[6] = A[6] | B[6]	;
assign s1 =    ~(A[7]|B[7])	;
assign cin =  A[7] & B[7] ;
assign out[7] = ~(s1|cin) ;
FullAdder f1(A[8],B[8],cin,out[8],carry[0]);
FullAdder f2(A[9],B[9],carry[0],out[9],carry[1]);
FullAdder f3(A[10],B[10],carry[1],out[10],carry[2]);
FullAdder f4(A[11],B[11],carry[2],out[11],carry[3]);
FullAdder f5(A[12],B[12],carry[3],out[12],carry[4]);
FullAdder f6(A[13],B[13],carry[4],out[13],carry[5]);
FullAdder f7(A[14],B[14],carry[5],out[14],carry[6]);
FullAdder f8(A[15],B[15],carry[6],out[15],carry[7]);
FullAdder f9(A[16],B[16],carry[7],out[16],carry[8]);  
FullAdder f10(A[17],B[17],carry[8],out[17],carry[9]);  
FullAdder f11(A[18],B[18],carry[9],out[18],carry[10]);  
FullAdder f12(A[19],B[19],carry[10],out[19],carry[11]);  
FullAdder f13(A[20],B[20],carry[11],out[20],carry[12]);  
FullAdder f14(A[21],B[21],carry[12],out[21],carry[13]);  
FullAdder f15(A[22],B[22],carry[13],out[22],carry[14]);  
FullAdder f16(A[23],B[23],carry[14],out[23],carry[15]);  
assign cout = carry[15];
endmodule
