`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:32:36 11/20/2025 
// Design Name: 
// Module Name:    GRF 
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
module GRF(
    input [4:0] A1,
    input [4:0] A2,
    input [4:0] A3,
    input [31:0] WD,
    input clk,
    input reset,
    input WE,
	 input [31:0] WPC,//jiexian
    output [31:0] RD1,
    output [31:0] RD2
    );
	 
	 reg [31:0] GRF [0:31];
	 
	 integer i;
	 
	 initial begin
        for(i = 0; i < 32; i = i + 1) begin
            GRF[i] = 0;
        end
    end
	 
	 always@(posedge clk) begin
		if(reset)begin
			for(i = 0;i < 32;i = i + 1)begin
			GRF[i] <= 0;
			end
		end
		else begin
			if(WE)begin
				if(A3 != 0)begin
					GRF[A3] <= WD;
				end
			end
		end	 
	 end
	 
	 assign RD1 = GRF[A1]; 
    assign RD2 = GRF[A2];


endmodule
