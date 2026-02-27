`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:18:44 12/03/2025 
// Design Name: 
// Module Name:    BE 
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
module BE(
    input [31:0] addr,
    input [31:0] data,
    input [5:0] type,
	 input Req,
    output [3:0] MemByteWrite,
    output [31:0] fixed_data
    );
	 
	 parameter SW = 6'b000110,
				  SB = 6'b010100,
				  SH = 6'b010101;
				  
	 assign MemByteWrite = (Req) ? 4'b0000 :
								  (type == SW) ? 4'b1111 :
								  (type == SH && addr[1] == 0) ? 4'b0011:
								  (type == SH && addr[1] == 1) ? 4'b1100:
								  (type == SB && addr[1:0] == 0) ? 4'b0001 :
								  (type == SB && addr[1:0] == 1) ? 4'b0010 :
								  (type == SB && addr[1:0] == 2) ? 4'b0100 :
								  (type == SB && addr[1:0] == 3) ? 4'b1000 : 0;
				
	 assign fixed_data =  (Req) ? 0 :
								 (type == SW) ? data :
                         (type == SH && addr[1] == 1'b0) ? {16'h0000, data[15:0]} : 
                         (type == SH && addr[1] == 1'b1) ? {data[15:0], 16'h0000} : 
                         (type == SB && addr[1:0] == 2'b00) ? {24'h000000, data[7:0]} : 
                         (type == SB && addr[1:0] == 2'b01) ? {16'h0000, data[7:0], 8'h00} : 
                         (type == SB && addr[1:0] == 2'b10) ? {8'h00, data[7:0], 16'h0000} : 
                         (type == SB && addr[1:0] == 2'b11) ? {data[7:0], 24'h000000} : data;


endmodule
