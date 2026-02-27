`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:27:07 11/20/2025 
// Design Name: 
// Module Name:    CMP 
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
module CMP(
    input [31:0] inputA,
    input [31:0] inputB,
    input [5:0] type,
    output zero
    );
	 
	 parameter BEQ = 6'b000111,
				  BNE = 6'b001000;
				  
	
	 assign zero = ((type == BEQ)&&(inputA == inputB)) ? 1 :
						((type == BNE)&&(inputA != inputB)) ? 1 : 0;


endmodule
