`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:09:35 11/20/2025 
// Design Name: 
// Module Name:    PC 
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
module PC(
    input clk,
    input reset,
    input PC_WE,
    input [31:0] NPC,
    output [31:0] PC
    );
	 
	 reg [31:0] regPC;
	 
	 always@(posedge clk)begin
		if(reset)begin
			regPC <= 32'h00003000;
		end
		else begin
			if(PC_WE)begin
				regPC <= NPC;
			end
		end
	 end
	 
	 assign PC = regPC;


endmodule
