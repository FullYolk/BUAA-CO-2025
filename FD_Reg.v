`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:54:06 11/18/2025 
// Design Name: 
// Module Name:    FD_Reg 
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
module FD_Reg(
    input [31:0] F_Instr,
    input [31:0] F_PCplus8,
    input [31:0] F_PC,
	 input [4:0] F_ExcCode,
	 input F_BD,
    input clk,
    input reset,
    input FD_WE,
    input FD_clear,
	 input Req,
    output reg [31:0] D_Instr,
    output reg [31:0] D_PCplus8,
    output reg [31:0] D_PC,
	 output reg D_BD,
	 output reg [4:0] FD_ExcCode
    );
	 
	 
	 always@(posedge clk)begin
		if(reset||FD_clear||Req)begin
			D_Instr <= 0;
			D_PCplus8 <= 0;
			D_PC <= reset ? 32'h00003000 : Req ? 32'h00004180 : F_PC;
			FD_ExcCode <= 0;
			D_BD <= reset ? 0 : Req ? 0 :F_BD;
		end
		else begin
			if(FD_WE)begin
				D_Instr <= F_Instr;
				D_PCplus8 <= F_PCplus8;
				D_PC <= F_PC;
				FD_ExcCode <= F_ExcCode;
				D_BD <= F_BD;
			end
			else begin
			end
		end
	 end
	 



endmodule
