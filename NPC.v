`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:19:29 11/20/2025 
// Design Name: 
// Module Name:    NPC 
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
module NPC(
    input [31:0] F_PC,
    input [25:0] imme26,
    input [31:0] GRF,
    input [15:0] imme16,
    input [1:0] NPC_Sel,
    input zero,
	 input Req,
    output [31:0] NPC
    );
	 
	 parameter PCPLUS4 = 2'b00,
				  IMME26 = 2'b01,
				  GRFCONST = 2'b10,
				  IMME16 = 2'b11;
	 
	 wire [31:0] sign_extend;
	 wire [31:0] NPC_pcplus4;
	 wire [31:0] NPC_imme26;
	 wire [31:0] NPC_GRF;
	 wire [31:0] NPC_imme16;
	 wire [31:0] NPC_Req;
	 
	 assign sign_extend = {{14{imme16[15]}},imme16,2'b00};
	 assign NPC_pcplus4 = F_PC + 4;
	 assign NPC_imme26 = {F_PC[31:28],imme26,2'b00};
	 assign NPC_GRF = GRF;
	 assign NPC_imme16 = sign_extend + F_PC;
	 assign NPC_Req = 32'h00004180;
	 
	 assign NPC = (Req) ? NPC_Req :
					  (NPC_Sel == PCPLUS4) ? NPC_pcplus4 :
					  (NPC_Sel == IMME26) ? NPC_imme26 :
					  (NPC_Sel == GRFCONST) ? NPC_GRF :
					  (NPC_Sel == IMME16 && zero) ? NPC_imme16 :
					  NPC_pcplus4;


endmodule
