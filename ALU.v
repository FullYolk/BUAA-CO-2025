`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:25:07 11/20/2025 
// Design Name: 
// Module Name:    ALU 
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
module ALU(
    input [31:0] inputA,
    input [31:0] inputB,
    input [5:0] type,
	 output [4:0] ExcCode,
    output reg [31:0] outputA
    );
	 
	 parameter ADD = 6'b000000,
				  SUB = 6'b000001,
				  ADDI = 6'b000010,
				  ORI = 6'b000011,
				  LUI = 6'b000100,
				  LW = 6'b000101,
				  SW = 6'b000110,
				  BEQ = 6'b000111,
				  BNE = 6'b001000,
				  J = 6'b001001,
				  JAL = 6'b001010,
				  JR = 6'b001011,
				  JALR = 6'b001100,
				  AND = 6'b001101,
				  OR = 6'b001110,
				  SLT = 6'b001111,
				  SLTU = 6'b010000,
				  ANDI = 6'b010001,
				  LB = 6'b010010,
				  LH = 6'b010011,
				  SB = 6'b010100,
				  SH = 6'b010101,
				  MULT = 6'b010110,
				  MULTU = 6'b010111,
				  DIV = 6'b011000,
				  DIVU = 6'b011001,
				  MFHI = 6'b011010,
				  MFLO = 6'b011011,
				  MTHI = 6'b011100,
				  MTLO = 6'b011101;
				  
	 wire [32:0] add_overflow_temp;
	 wire [32:0] sub_overflow_temp;
	 wire overflow;
	 wire [31:0] AaddB;
	 assign AaddB = inputA + inputB;
		
	 always @(*) begin
        case(type)
            ADD, ADDI, LW, LH, LB, SW, SH, SB : outputA = inputA + inputB;
            SUB: outputA = inputA - inputB;
            ORI, OR: outputA = inputA | inputB;
            LUI: outputA = {inputB[15:0],16'b0};
				AND, ANDI: outputA = inputA & inputB;
				SLT: outputA = ($signed(inputA) < $signed(inputB)) ? 1 : 0;
				SLTU: outputA = (inputA < inputB) ? 1 : 0;
            default: outputA = 32'h0;
        endcase
    end
	 
	 assign add_overflow_temp = {inputA[31], inputA} + {inputB[31], inputB};
	 assign sub_overflow_temp = {inputA[31], inputA} - {inputB[31], inputB};
	 assign overflow = ((type == ADD || type == ADDI || type == LW || type == LH || type == LB || 
                    type == SW || type == SH || type == SB) && (add_overflow_temp[32] != add_overflow_temp[31])) ? 1'b1 : 
                  ((type == SUB) && (sub_overflow_temp[32] != sub_overflow_temp[31])) ? 1'b1 : 1'b0;
						
	 assign ExcCode = (type == LW && AaddB[1:0] != 0) ? 4 :
							(type == LH && AaddB[0]!= 0) ? 4:
							(type == SW && AaddB[1:0] != 0) ? 5 :
							(type == SH && AaddB[0] != 0) ? 5 :
							(type == LW && !((AaddB >= 32'h00000000 && AaddB < 32'h00003000) || (AaddB >= 32'h00007f00 && AaddB < 32'h00007f0c) || 
							(AaddB >= 32'h00007f10 && AaddB < 32'h00007f1c) || (AaddB >= 32'h00007f20 && AaddB < 32'h00007f24))) ? 4 :
							((type == LH || type == LB) && !((AaddB >= 32'h00000000 && AaddB < 32'h00003000) || 
							(AaddB >= 32'h00007f20 && AaddB < 32'h00007f24))) ? 4 :
							(type == SW && !((AaddB >= 32'h00000000 && AaddB < 32'h00003000) || (AaddB >= 32'h00007f00 && AaddB < 32'h00007f08) || 
							(AaddB >= 32'h00007f10 && AaddB < 32'h00007f18) || (AaddB >= 32'h00007f20 && AaddB < 32'h00007f24))) ? 5 :
							((type == SH || type == SB) && !((AaddB >= 32'h00000000 && AaddB < 32'h00003000) || 
							(AaddB >= 32'h00007f20 && AaddB < 32'h00007f24))) ? 5:
							((type == LW || type == LH || type == LB) && overflow) ? 4 :
							((type == SW || type == SH || type == SB) && overflow) ? 5 :
							((type == ADD || type == SUB || type == ADDI) && overflow) ? 12 : 0;
							
	 

endmodule
