`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:20:10 11/18/2025 
// Design Name: 
// Module Name:    EM_Reg 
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
module EM_Reg(
    input clk,
    input reset,
    input EM_WE,
    input EM_clear,
    input [31:0] E_Instr,
    input [31:0] E_outputA,
    input [4:0] E_A3,
    input [31:0] E_PCplus8,
    input [31:0] E_PC,
    input [31:0] E_RD2,
	 input [4:0] E_ExcCode,
	 input E_BD,
	 input Req,
	 output reg M_BD,
	 output reg [4:0] M_ExcCode,
    output reg [31:0] M_Instr,
    output reg [31:0] M_outputA,
    output reg [4:0] M_A3,
    output reg [31:0] M_PCplus8,
    output reg [31:0] M_PC,
    output reg [31:0] M_RD2
    );
	 
	 always@(posedge clk)begin
		if(reset||EM_clear||Req)begin
			M_Instr <= 0;
			M_outputA <= 0;
			M_A3 <= 0;
			M_PCplus8 <= 0;
			M_PC <= reset ? 32'h00003000 : Req ? 32'h00004180 : E_PC;
			M_RD2 <= 0;
			M_ExcCode <= 0;
			M_BD <= reset ? 0 : Req ? 0 : E_BD;
		end
		else begin
			if(EM_WE)begin
				M_Instr <= E_Instr;
				M_outputA <= E_outputA;
				M_A3 <= E_A3;
				M_PCplus8 <= E_PCplus8;
				M_PC <= E_PC;
				M_RD2 <= E_RD2;	
				M_ExcCode <= E_ExcCode;
				M_BD <= E_BD;
			end
		end
	 end



endmodule
