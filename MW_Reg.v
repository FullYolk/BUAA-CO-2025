`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:31:39 11/18/2025 
// Design Name: 
// Module Name:    MW_Reg 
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
module MW_Reg(
    input clk,
    input reset,
    input MW_WE,
    input MW_clear,
	 input Req,
    input [31:0] M_Instr,
    input [31:0] M_outputA,
    input [31:0] M_data,
    input [31:0] M_PCplus8,
    input [4:0] M_A3,
    input [31:0] M_PC,
    output reg [31:0] W_Instr,
    output reg [31:0] W_outputA,
    output reg [31:0] W_data,
    output reg [31:0] W_PCplus8,
    output reg [4:0] W_A3,
    output reg [31:0] W_PC
    );
		
	always@(posedge clk)begin
		if(reset||MW_clear||Req)begin
			W_Instr <= 0;
			W_outputA <= 0;
			W_data <= 0;
			W_PCplus8 <= 0;
			W_A3 <= 0;
			W_PC <= reset ? 32'h00003000 : Req ? 32'h00004180 : M_PC;
		end
		else begin
			if(MW_WE)begin
				W_Instr <= M_Instr;
				W_outputA <= M_outputA;
				W_data <= M_data;
				W_PCplus8 <= M_PCplus8;
				W_A3 <= M_A3;
				W_PC <= M_PC;
			end
		end
	end

endmodule
