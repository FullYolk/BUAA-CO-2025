`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:00:37 11/20/2025 
// Design Name: 
// Module Name:    Controller 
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
module Controller(
    input [5:0] opcode,
    input [5:0] funct,
	input [31:0] Instr,
    output [5:0] type,
    output [1:0] NPC_Sel,
    output RegWrite,
    output EXTop,
    output ALUsrc,
    output RegDst,
    output MemtoReg,
    output PCtoReg,
    output Regra,
	 output mffix,
	 output start,
	 output cpzfix,
	 output cpzWrite,
	 output [5:0] ExcCode,
	 output [3:0] t_rs,
	 output [3:0] t_rt,
	 output [3:0] t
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
				  MTLO = 6'b011101,
				  MFCZ = 6'b011110,
				  MTCZ = 6'b011111,
				  NOP = 6'b100000,
				  SYSCALL = 6'b100001,
				  ERET = 6'b100010;
				  
	 wire [4:0] rs;

	 
	 wire add;
	 wire sub;
	 wire addi;
	 wire ori;
	 wire lui;
	 wire lw;
	 wire sw;
	 wire beq;
	 wire bne;
	 wire j;
	 wire jal;
	 wire jr;
	 wire jalr;
	 wire andd;//andd as and
	 wire orr;//orr as or
	 wire slt;
	 wire sltu;
	 wire andi;
	 wire lb;
	 wire lh;
	 wire sb;
	 wire sh;
	 wire mult;
	 wire multu;
	 wire div;
	 wire divu;
	 wire mfhi;
	 wire mflo;
	 wire mthi;
	 wire mtlo;
	 wire mfcz;
	 wire mtcz;
	 wire nop;
	 wire syscall;
	 wire eret;
	 
	 assign rs = Instr[25:21];
	 
	 assign add = ((opcode == 0)&&(funct == 6'h20)) ? 1 : 0;
	 assign sub = ((opcode == 0)&&(funct == 6'h22)) ? 1 : 0;
	 assign addi = (opcode == 6'h08) ? 1 : 0;
	 assign ori = (opcode == 6'h0d) ? 1 : 0;
	 assign lui = (opcode == 6'h0f) ? 1 : 0;
	 assign lw = (opcode == 6'h23) ? 1 : 0;
	 assign sw = (opcode == 6'h2b) ? 1 : 0;
	 assign beq = (opcode == 6'h04) ? 1 : 0;
	 assign bne = (opcode == 6'h05) ? 1 : 0;
	 assign j = (opcode == 6'h02) ? 1 : 0;
	 assign jal = (opcode == 6'h03) ? 1 : 0;
	 assign jr = ((opcode == 0)&&(funct == 6'h08)) ? 1 : 0;
	 assign jalr = ((opcode == 0)&&(funct == 6'h09)) ? 1 : 0;
	 assign andd = ((opcode == 0)&&(funct == 6'b100100)) ? 1 : 0;
	 assign orr = ((opcode == 0)&&(funct == 6'b100101)) ? 1 : 0;
	 assign slt = ((opcode == 0)&&(funct == 6'b101010)) ? 1 : 0;
	 assign sltu = ((opcode == 0)&&(funct == 6'b101011)) ? 1 : 0;
	 assign andi = (opcode == 6'b001100) ? 1 : 0;
	 assign lb = (opcode == 6'b100000) ? 1 : 0;
	 assign lh = (opcode == 6'b100001) ? 1 : 0;
	 assign sb = (opcode == 6'b101000) ? 1 : 0;
	 assign sh = (opcode == 6'b101001) ? 1 : 0;
	 assign mult = ((opcode == 0)&&(funct == 6'b011000)) ? 1 : 0;
	 assign multu = ((opcode == 0)&&(funct == 6'b011001)) ? 1 : 0;
	 assign div = ((opcode == 0)&&(funct == 6'b011010)) ? 1 : 0;
	 assign divu = ((opcode == 0)&&(funct == 6'b011011)) ? 1 : 0;
	 assign mfhi = ((opcode == 0)&&(funct == 6'b010000)) ? 1 : 0;
	 assign mflo = ((opcode == 0)&&(funct == 6'b010010)) ? 1 : 0;
	 assign mthi = ((opcode == 0)&&(funct == 6'b010001)) ? 1 : 0;
	 assign mtlo = ((opcode == 0)&&(funct == 6'b010011)) ? 1 : 0;
	 assign mfcz = ((opcode == 6'b010000) && (rs == 0)) ? 1 : 0;
	 assign mtcz = ((opcode == 6'b010000) && (rs == 5'b00100)) ? 1 : 0;
	 assign nop = (Instr == 0) ? 1 : 0;
	 assign syscall = ((opcode == 0) && (funct == 6'b001100)) ? 1 : 0;
	 assign eret = (Instr == 32'b01000010000000000000000000011000);
	 
	 
	 assign NPC_Sel = (j|jal) ? 1 :
							(jr|jalr) ? 2 :
							(beq|bne) ? 3 : 0;
	 assign RegWrite = (add|sub|addi|ori|lui|lw|lh|lb|jal|jalr|andd|orr|slt|sltu|andi|mfhi|mflo|mfcz) ? 1 : 0;
	 assign EXTop = (addi|lw|lh|lb|sw|sh|sb) ? 1 : 0;
	 assign ALUsrc = (addi|ori|lui|lw|lh|lb|sw|sh|sb|andi) ? 1 : 0;
	 assign RegDst = (add|sub|jalr|andd|orr|slt|sltu|mfhi|mflo) ? 1 : 0;
	 assign MemtoReg = (lw|lh|lb) ? 1 : 0;
	 assign PCtoReg = (jal|jalr) ? 1 : 0;
	 assign Regra = (jal) ? 1 : 0;
	 assign mffix = (mfhi|mflo) ? 1 : 0;
	 assign start = (mult | multu | div | divu) ? 1 : 0;
	 assign cpzfix = (mfcz) ? 1 : 0;
	 assign cpzWrite = (mtcz) ? 1 : 0;
	 assign ExcCode = (type == SYSCALL) ? 8 :
							(type == 6'b111111) ? 10 : 0;
	 
	 assign type = (add) ? ADD:
						(sub) ? SUB:
						(addi) ? ADDI:
						(ori) ? ORI:
						(lui) ? LUI:
						(lw) ? LW:
						(sw) ? SW:
						(beq) ? BEQ:
						(bne) ? BNE:
						(j) ? J:
						(jal) ? JAL:
						(jr) ? JR:
						(jalr) ? JALR:
						(andd) ? AND :
						(orr) ? OR :
						(slt) ? SLT :
						(sltu) ? SLTU :
						(andi) ? ANDI :
						(lb) ? LB :
						(lh) ? LH :
						(sb) ? SB :
						(sh) ? SH :
						(mult) ? MULT :
						(multu) ? MULTU :
						(div) ? DIV :
						(divu) ? DIVU :
						(mfhi) ? MFHI :
						(mflo) ? MFLO :
						(mthi) ? MTHI :
						(mtlo) ? MTLO :
						(mfcz) ? MFCZ :
						(mtcz) ? MTCZ :
						(nop) ? NOP :
						(syscall) ? SYSCALL :6'b111111;//1111 as error
						
	 assign t_rs = (add) ? 4'h1 :
						(sub) ? 4'h1 :
						(addi) ? 4'h1 :
						(ori) ? 4'h1 :
						(lui) ? 4'hf :// 1111 as null
						(lw) ? 4'h1 :
						(lh) ? 4'h1 :
						(lb) ? 4'h1 :
						(sw) ? 4'h1 :
						(sh) ? 4'h1 :
						(sb) ? 4'h1 :
						(beq) ? 4'h0 :
						(bne) ? 4'h0 :
						(j) ? 4'hf :
						(jal) ? 4'hf :
						(jr) ? 4'h0 :
						(jalr) ? 4'h0 :
						(andd) ? 4'h1 :
						(orr) ? 4'h1 :
						(slt) ? 4'h1 :
						(sltu) ? 4'h1 :
						(andi) ? 4'h1 :
						(mult) ? 4'h1 :
						(multu) ? 4'h1 :
						(div) ? 4'h1 :
						(divu) ? 4'h1 :
						(mfhi) ? 4'hf :
						(mflo) ? 4'hf :
						(mthi) ? 4'h1 :
						(mtlo) ? 4'h1 :
						(mfcz) ? 4'hf :
						(mtcz) ? 4'hf :
						(nop) ? 4'hf :
						(syscall) ? 4'hf :4'hf;
						
	 assign t_rt = (add) ? 4'h1 :
						(sub) ? 4'h1 :
						(addi) ? 4'hf :
						(ori) ? 4'hf :
						(lui) ? 4'hf :
						(lw) ? 4'hf :
						(lh) ? 4'hf :
						(lb) ? 4'hf :
						(sw) ? 4'h2 :
						(sh) ? 4'h2 :
						(sb) ? 4'h2 :
						(beq) ? 4'h0 :
						(bne) ? 4'h0 :
						(j) ? 4'hf :
						(jal) ? 4'hf :
						(jr) ? 4'hf :
						(jalr) ? 4'hf :
						(andd) ? 4'h1 :
						(orr) ? 4'h1 :
						(slt) ? 4'h1 :
						(sltu) ? 4'h1 :
						(andi) ? 4'hf :
						(mult) ? 4'h1 :
						(multu) ? 4'h1 :
						(div) ? 4'h1 :
						(divu) ? 4'h1 :
						(mfhi) ? 4'hf :
						(mflo) ? 4'hf :
						(mthi) ? 4'hf :
						(mtlo) ? 4'hf :
						(mfcz) ? 4'hf :
						(mtcz) ? 4'h2 :
						(nop) ? 4'hf :
						(syscall) ? 4'hf :4'hf;
						
	 assign t = (add) ? 4'h2 :
					(sub) ? 4'h2 :
					(addi) ? 4'h2 :
					(ori) ? 4'h2 :
					(lui) ? 4'h2 :
					(lw) ? 4'h4 :
					(lh) ? 4'h4 :
					(lb) ? 4'h4 :
					(sw) ? 4'hf :
					(sh) ? 4'hf :
					(sb) ? 4'hf :
					(beq) ? 4'hf :
					(bne) ? 4'hf :
					(j) ? 4'hf :
					(jal) ? 4'h0 :
					(jr) ? 4'hf :
					(jalr) ? 4'h0 :
					(andd) ? 4'h2 :
					(orr) ? 4'h2 :
					(slt) ? 4'h2 :
					(sltu) ? 4'h2 :
					(andi) ? 4'h2 :
					(mult) ? 4'hf :
					(multu) ? 4'hf :
					(div) ? 4'hf :
					(divu) ? 4'hf :
					(mfhi) ? 4'h2 :
					(mflo) ? 4'h2 :
					(mthi) ? 4'hf :
					(mtlo) ? 4'hf :
					(mfcz) ? 4'h3 :
					(mtcz) ? 4'hf :
					(syscall) ? 4'hf :4'hf;
					
					




endmodule
