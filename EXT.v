`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:35:32 11/20/2025 
// Design Name: 
// Module Name:    EXT 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module EXT(
    input [15:0] imme16,
    input EXTop,
    output reg [31:0] ext32
    );
	 
	 always @(*) begin
        if (EXTop) begin
            if (imme16[15] == 1'b1) 
                ext32 = {16'hffff, imme16};
            else if (imme16[15] == 1'b0)
                ext32 = {16'h0000, imme16};
            else
                ext32 = {16'h0000, imme16};  
        end
        else begin
            ext32 = {16'h0000, imme16};
        end
    end

endmodule
