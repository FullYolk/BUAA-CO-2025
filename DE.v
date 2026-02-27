`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:50:21 12/03/2025 
// Design Name: 
// Module Name:    DE 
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
module DE(
    input [31:0] addr,
    input [31:0] data,
    input [5:0] type,
    output [31:0] fixed_data
    );
	 
	 parameter LW = 6'b000101,
				  LB = 6'b010010,
				  LH = 6'b010011;
		
	 wire [15:0] half_data;
	 wire [7:0] byte_data;
	 
	 assign half_data = ((type == LH)&&(addr[1] == 0)) ? data[15:0] :
							  ((type == LH)&&(addr[1] == 1)) ? data[31:16] : 0;
							
	 assign byte_data = ((type == LB)&&(addr[1:0] == 0)) ? data[7:0] :
							  ((type == LB)&&(addr[1:0] == 1)) ? data[15:8] :
							  ((type == LB)&&(addr[1:0] == 2)) ? data[23:16] :
							  ((type == LB)&&(addr[1:0] == 3)) ? data[31:24] : 0;
							  
	 assign fixed_data = (type == LW) ? data:
								(type == LH) ? {{16{half_data[15]}},half_data} :
								(type == LB) ? {{24{byte_data[7]}},byte_data} : data;

endmodule
