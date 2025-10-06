`timescale 1ns / 1ps
module BarrelShifter(
    input [23:0] In,
    output reg [23:0] Out,
	input [4:0] Shift
    );

reg [23:0] temp;
reg [23:0] temp1;
reg [23:0] temp2;
reg [23:0] temp3;
reg [23:0] temp4;
always @(*) begin
   
    // Shift[0]: shift by 1
    if (Shift[0]) begin
        temp <= {1'b0,In[23:1]};
	end else begin
	temp <=In;
	end
    

    // Shift[1]: shift by 2
    if (Shift[1]) begin
        temp1 <= {2'b00,temp[23:2]};
    end else begin
	temp1 <=temp;
	end

    // Shift[2]: shift by 4
    if (Shift[2]) begin
        temp2 <= {4'b0000,temp1[23:4]};
    end else begin
	temp2 <=temp1;
	end

    // Shift[3]: shift by 8
    if (Shift[3]) begin
        temp3 <= {8'b00000000,temp2[23:8]};
    end else begin
	temp3 <=temp2;
	end

    // Shift[4]: shift by 16
    if (Shift[4]) begin
        temp4 <= {16'b0,temp3[23:16]};
    end else begin
	temp4 <=temp3;
	end

    // assign result
    Out <= temp4;
end

endmodule


