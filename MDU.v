`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:53:57 12/03/2025 
// Design Name: 
// Module Name:    MDU 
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
module MDU(
    input clk,
    input reset,
    input [31:0] inputA,
    input [31:0] inputB,
    input [5:0] type,
	 input start,
	 input Req,
    output [31:0] outputB,
	 output busy
    );
	 
	 reg [31:0] HI;
	 reg [31:0] LO;
	 reg [3:0] count;
	 
	 parameter MULT = 6'b010110,
				  MULTU = 6'b010111,
				  DIV = 6'b011000,
				  DIVU = 6'b011001,
				  MFHI = 6'b011010,
				  MFLO = 6'b011011,
				  MTHI = 6'b011100,
				  MTLO = 6'b011101;
				  
				  
	 always@(posedge clk) begin
		if(reset)begin
			HI <= 0;
			LO <= 0;
			count <= 0;
		end
		else if (~Req)begin
			if(type == MULT)begin
				{HI,LO} <= $signed(inputA) * $signed(inputB);
			end
			else if(type == MULTU)begin
				{HI,LO} <= inputA * inputB;
			end
			else if(type == DIV)begin
				if(inputB != 0)begin
					HI <= $signed(inputA) % $signed(inputB);
					LO <= $signed(inputA) / $signed(inputB);
				end
			end
			else if(type == DIVU)begin
				if(inputB != 0)begin
					HI <= inputA % inputB;
					LO <= inputA / inputB;
				end
			end
			else if(type == MTHI)begin
				HI <= inputA;
			end
			else if(type == MTLO)begin
				LO <= inputA;
			end
			
			if (start) begin
				if (type == MULT || type == MULTU) begin
					count <= 5;
				end
				else if(type == DIV ||type == DIVU) begin
					count <= 10;
				end
			end
			
			if(count != 0)begin
				count <= count - 1;
			end
		end
	 end
	 
	 
	 assign outputB = (type == MFHI) ? HI:
							(type == MFLO) ? LO: 0;
							
	 
	 assign busy = (count != 0) ? 1 : 0;
	 
	 


endmodule
