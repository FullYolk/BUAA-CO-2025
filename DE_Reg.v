`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:06:36 11/18/2025 
// Design Name: 
// Module Name:    DE_Reg 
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
module DE_Reg(
    input clk,
    input reset,
    input DE_WE,
    input DE_clear,
    input [31:0] D_Instr,
    input [31:0] D_RD1,
    input [31:0] D_RD2,
    input [4:0] D_A3,
    input [31:0] D_PCplus8,
    input [31:0] D_ext32,
    input [31:0] D_PC,
	 input [4:0] D_ExcCode,
	 input D_BD,
	 input Req,
	 output reg E_BD,
	 output reg [4:0] E_ExcCode,
    output reg [31:0] E_Instr,
    output reg [31:0] E_RD1,
    output reg [31:0] E_RD2,
    output reg [4:0] E_A3,
    output reg [31:0] E_PCplus8,
    output reg [31:0] E_ext32,
    output reg [31:0] E_PC
    );
	 
	 always@(posedge clk)begin
		if(reset||DE_clear||Req)begin
			E_Instr <= 0;
			E_RD1 <= 0;
			E_RD2 <= 0;
			E_A3 <= 0;
			E_PCplus8 <= 0;
			E_ext32 <= 0;
			E_PC <= reset ? 32'h00003000 : Req ? 32'h00004180 : D_PC;
			E_ExcCode <= 0;
			E_BD <= reset ? 0 : Req ? 0 : D_BD;
		end
		else begin
			if(DE_WE)begin
				E_Instr <= D_Instr;
				E_RD1 <= D_RD1;
				E_RD2 <= D_RD2;
				E_A3 <= D_A3;
				E_PCplus8 <= D_PCplus8;
				E_ext32 <= D_ext32;
				E_PC <= D_PC;
				E_ExcCode <= D_ExcCode;
				E_BD <= D_BD;
			end
		end
	 end


endmodule
