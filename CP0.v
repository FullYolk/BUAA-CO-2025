`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:56:59 12/17/2025 
// Design Name: 
// Module Name:    CP0 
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
module CP0(
	 input clk,
	 input reset,
	 input WE,
	 
	 input [4:0] addr,
	 input [31:0] WD,
	 input [31:0] VPC,
	 input BD,
	 input [4:0] ExcCode,
	 input [5:0] HWInt,
	 input EXLclr,
	 
	 output [31:0] data,
	 output [31:0] EPCout,
	 output Req
    );
	 
	 reg [31:0] SR;
	 reg [31:0] Cause;
	 reg [31:0] EPC;
	 reg [31:0] PRId; //It's My CPU!!!!!
	 
	 `define SR_IM SR[15:10] //if 1 allow to deeal with out interrupt of the device
	 `define SR_EXL SR[1] //if 0 cope with exception(1 means interrupting)
	 `define SR_IE SR[0] //if 1 cope with out interrupt
	 
	 `define Cause_BD Cause[31]//if 1 means the instruction is in the delay slot
	 `define Cause_IP Cause[15:10]//if one means the device let out out interrupt signal
	 `define Cause_ExcCode Cause[6:2]//means thee ExcCode
	 
	 always@(posedge clk)begin
		if (reset)begin
			SR <= 0;
			Cause <= 0;
			EPC <= 0;
			PRId <= 32'h000f0529;
		end
		else begin
			if (WE && ~Req)begin
				if (addr == 5'b01100) SR <= WD;
				else if (addr == 5'b01110) EPC <= WD;
				else begin
				end
			end
			if (Req) begin
				`SR_EXL <= 1;
				`Cause_BD <= BD;
				`Cause_ExcCode <= (~`SR_EXL && `SR_IE && (`SR_IM & HWInt)) ? 0 : ExcCode;
				EPC <= (BD) ? (VPC - 4) : VPC;
			end
			if (EXLclr) begin
				`SR_EXL <= 0;
			end
			`Cause_IP <= HWInt;
		end
	 end
	 

	 assign data = (addr == 12) ? SR:
						(addr == 13) ? Cause :
						(addr == 14) ? EPC :
						(addr == 15) ? PRId : 0;
	 
	 assign EPCout = EPC;
	 
	 assign Req = (~`SR_EXL && ((`SR_IE && (`SR_IM & HWInt))||(ExcCode)));
	 
	 


endmodule
