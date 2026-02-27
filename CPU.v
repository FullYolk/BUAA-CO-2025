`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:39:01 11/20/2025 
// Design Name: 
// Module Name:    mips 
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
module CPU(
    input clk,
    input reset,
	 
	input [31:0] i_inst_rdata,
    input [31:0] m_data_rdata,
    output [31:0] i_inst_addr,
    output [31:0] m_data_addr,
    output [31:0] m_data_wdata,
    output [3 :0] m_data_byteen,
    output [31:0] m_inst_addr,
    output w_grf_we,
    output [4:0] w_grf_addr,
    output [31:0] w_grf_wdata,
    output [31:0] w_inst_addr,
	 input [5:0] HWInt,
	 output [31:0] macroscopic_pc
    );
	 
	 wire [31:0] EPC;
	 
	 //F
	 wire [31:0] F_PC;
	 wire [31:0] F_NPC;
	 wire [31:0] F_PCplus8;
	 wire F_BD;
	 
	 wire [4:0] F_ExcCode;
	 wire [31:0] F_fixedInstr;
	 
	 //PC NPC
	 
	 wire [31:0] F_Instr;
	 wire [4:0] FD_ExcCode;
	 
	 wire [31:0] F_oldPC;
	 
	 //IM
	 
	 
	 //D
	 wire D_RegDst;
	 wire [1:0] D_NPC_Sel;
	 wire D_EXTop;
	 wire D_Regra;
	 wire [5:0] D_type;
	 wire [3:0] D_t_rs;
	 wire [3:0] D_t_rt;
	 wire [3:0] D_t;
	 wire D_BD;
	 
	 //Controller
	 
	 wire D_ismult;// judge if D is 8 of mul/divs
	 
	 wire [31:0] D_Instr;
	 wire [5:0] D_opcode;
	 wire [4:0] D_rs;
	 wire [4:0] D_rt;
	 wire [4:0] D_rd;
	 wire [4:0] D_shamt;
	 wire [5:0] D_funct;
	 wire [15:0] D_imme16;
	 wire [25:0] D_imme26;
	 
	 //instr
	 
	 wire [4:0] D_A1;
	 wire [4:0] D_A2;
	 wire [4:0] D_A3;
	 wire [31:0] D_RD1;
	 wire [31:0] D_RD2;
	 
	 //GRF
	 
	 wire [31:0] D_ext32;
	 
	 //EXT
	 
	 wire D_zero;
	 
	 //cmp
	 
	 wire [31:0] D_PC;
	 wire [31:0] D_PCplus8;
	 
	 wire [4:0] D_fixedExcCode;
	 wire [4:0] D_ExcCode;
	 wire [4:0] DE_ExcCode;
	 
	 wire D_eret;
	 
	 
	 
	 //FDreg
	 
	 //E
	 
	 wire E_ALUsrc;
	 wire E_mffix;
	 wire E_start;
	 wire [5:0] E_type;
	 wire [3:0] E_t_rs;
	 wire [3:0] E_t_rt;
	 wire [3:0] E_t;
	 wire E_BD;
	 
	 //Controller
	 
	 wire [31:0] E_Instr;
	 wire [5:0] E_opcode;
	 wire [4:0] E_rs;
	 wire [4:0] E_rt;
	 wire [4:0] E_rd;
	 wire [4:0] E_shamt;
	 wire [5:0] E_funct;
	 wire [15:0] E_imme16;
	 wire [25:0] E_imme26;
	 
	 //instr
	 
	 wire [31:0] E_inputA;
	 wire [31:0] E_inputB;
	 wire [31:0] E_outputA;
	 wire [31:0] E_outputB;
	 wire [31:0] E_fixedoutputA;
	 wire E_busy;//from mdu
	 
	 //ALU
	 
	 wire [31:0] E_PC;
	 wire [31:0] E_PCplus8;
	 wire [31:0] E_RD1;
	 wire [31:0] E_RD2;
	 wire [4:0] E_A3;
	 wire [31:0] E_ext32;
	 
	 wire [4:0] E_ExcCode;
	 wire [4:0] E_fixedExcCode;
	 
	 wire [4:0] EM_ExcCode;
	 //regDE
	 
	 //M
	 
	 wire M_MemWrite;
	 wire [5:0] M_type;
	 wire [3:0] M_t_rs;
	 wire [3:0] M_t_rt;
	 wire [3:0] M_t;
	 wire [31:0] M_fixedWD_Mem;
	 wire [31:0] M_fixeddata;
	 wire [3:0] M_MemByteWrite;
	 wire M_cpzfix;
	 wire M_cpzWrite;
	 wire M_BD;
	 wire [31:0] M_outputC;
	 
	 //Controller
	 
	 wire [31:0] M_Instr;
	 wire [5:0] M_opcode;
	 wire [4:0] M_rs;
	 wire [4:0] M_rt;
	 wire [4:0] M_rd;
	 wire [4:0] M_shamt;
	 wire [5:0] M_funct;
	 wire [15:0] M_imme16;
	 wire [25:0] M_imme26;
	 
	 //instr
	 
	 wire [31:0] M_Address;
	 wire [31:0] M_WD_Mem;
	 wire [31:0] M_data;
	 
	 //DM
	 
	 wire [31:0] M_PC;
	 wire [31:0] M_PCplus8;
	 wire [31:0] M_outputA;
	 wire [31:0] M_RD2;
	 wire [4:0] M_A3;
	 
	 wire [31:0] M_fixedoutputA;
	 
	 wire [4:0] M_fixedExcCode;
	 
	 wire M_eret;
	 //regEM
	 
	 //W
	 
	 wire W_MemtoReg;
	 wire W_RegWrite;
	 wire W_PCtoReg;
	 wire [5:0] W_type;
	 wire [3:0] W_t_rs;
	 wire [3:0] W_t_rt;
	 wire [3:0] W_t;
	 
	 //Controller
	 
	 wire [31:0] W_Instr;
	 wire [5:0] W_opcode;
	 wire [4:0] W_rs;
	 wire [4:0] W_rt;
	 wire [4:0] W_rd;
	 wire [4:0] W_shamt;
	 wire [5:0] W_funct;
	 wire [15:0] W_imme16;
	 wire [25:0] W_imme26;
	 
	 //instr
	 
	 wire [4:0] W_A3;
	 wire [31:0] W_WD_Reg;
	 
	 //GRF
	 
	 wire [31:0] W_PC;
	 wire [31:0] W_PCplus8;
	 wire [31:0] W_outputA;
	 wire [31:0] W_data;
	 
	 //MWreg
	 
	 wire [31:0] D_fixedRD1;
	 wire [31:0] D_fixedRD2;
	 wire [31:0] E_fixedRD1;
	 wire [31:0] E_fixedRD2;
	 wire [31:0] M_fixedRD2;
	 
	 //fixed after transfer
	 
	 wire [3:0] D_t_rsuse;
    wire [3:0] D_t_rtuse;
    wire [3:0] D_t_new;

    wire [3:0] E_t_rsuse;
    wire [3:0] E_t_rtuse;
    wire [3:0] E_t_new;

    wire [3:0] M_t_rsuse;
    wire [3:0] M_t_rtuse;
    wire [3:0] M_t_new;

    wire [3:0] W_t_rsuse;
    wire [3:0] W_t_rtuse;
    wire [3:0] W_t_new;
	 
	 //tresuse,trtuse,tnew;
	 
	 wire E_isPCplus8;
	 wire M_isPCplus8;
	 
	 //judge if transfer from PCplus8(F part)
	 
	 wire D_RD1_from_E_PCplus8;
	 wire D_RD2_from_E_PCplus8;
	 
	 wire D_RD1_from_M_PCplus8;
    wire D_RD2_from_M_PCplus8;
    wire E_RD1_from_M_PCplus8;
    wire E_RD2_from_M_PCplus8;
    
    wire D_RD1_from_M;
    wire D_RD2_from_M;
    wire E_RD1_from_M;
    wire E_RD2_from_M;
    
    wire D_RD1_from_W;
    wire D_RD2_from_W;
    wire E_RD1_from_W;
    wire E_RD2_from_W;
    wire M_RD2_from_W;
	 
	 //15 transfer ways
	 
	 wire PC_WE;
	 wire FD_WE;
	 wire DE_WE;
	 wire EM_WE;
	 wire MW_WE;
	 
	 wire FD_clear;
	 wire DE_clear;
	 wire EM_clear;
	 wire MW_clear;
	 
	 //WE AND CLEAR;
	 
	 wire D_stall;
	 //if stall
	 
	 wire Req;
	 
	 //F part
	 PC PC (.clk(clk),.reset(reset),.PC_WE(PC_WE),.NPC(F_NPC),.PC(F_oldPC));
	 NPC NPC(.F_PC(F_PC),.NPC_Sel(D_NPC_Sel),.zero(D_zero),.imme16(D_imme16),.imme26(D_imme26),.GRF(D_fixedRD1),.NPC(F_NPC),.Req(Req));
	 FD_Reg FD_Reg(.clk(clk),.reset(reset),.Req(Req),.FD_WE(FD_WE),.FD_clear(FD_clear),.F_Instr(F_fixedInstr),.F_PC(F_PC),.F_PCplus8(F_PCplus8),.F_ExcCode(F_ExcCode),.F_BD(F_BD),.D_BD(D_BD),.D_Instr(D_Instr),.D_PC(D_PC),.D_PCplus8(D_PCplus8),.FD_ExcCode(FD_ExcCode));
	 
	 //D part
	 Controller DController (.opcode(D_opcode),.funct(D_funct),.RegDst(D_RegDst),.NPC_Sel(D_NPC_Sel),.EXTop(D_EXTop),.Regra(D_Regra),.type(D_type),.t_rs(D_t_rs),.t_rt(D_t_rt),.t(D_t),.Instr(D_Instr),.ExcCode(D_ExcCode));
	 GRF GRF(.clk(clk),.reset(reset),.WE(W_RegWrite),.A1(D_A1),.A2(D_A2),.A3(W_A3),.WD(W_WD_Reg),.RD1(D_RD1),.RD2(D_RD2),.WPC(W_PC));
	 //PART OF grf IS PART w
	 EXT EXT(.imme16(D_imme16),.EXTop(D_EXTop),.ext32(D_ext32));
	 CMP CMP(.inputA(D_fixedRD1),.inputB(D_fixedRD2),.type(D_type),.zero(D_zero));
	 DE_Reg DE_Reg(.clk(clk),.reset(reset),.Req(Req),.DE_WE(DE_WE),.DE_clear(DE_clear),
	 .D_Instr(D_Instr),.D_PC(D_PC),.D_PCplus8(D_PCplus8),.D_RD1(D_fixedRD1),.D_RD2(D_fixedRD2),.D_A3(D_A3),.D_ext32(D_ext32),.D_ExcCode(D_fixedExcCode),.D_BD(D_BD),
	 .E_Instr(E_Instr),.E_PC(E_PC),.E_PCplus8(E_PCplus8),.E_RD1(E_RD1),.E_RD2(E_RD2),.E_A3(E_A3),.E_ext32(E_ext32),.E_ExcCode(DE_ExcCode),.E_BD(E_BD));
	 
	 //E part
	 
	 Controller EController(.opcode(E_opcode),.funct(E_funct),.ALUsrc(E_ALUsrc),.mffix(E_mffix),.start(E_start),.type(E_type),.t_rs(E_t_rs),.t_rt(E_t_rt),.t(E_t),.Instr(E_Instr));
	 ALU ALU (.inputA(E_inputA),.inputB(E_inputB),.type(E_type),.outputA(E_outputA),.ExcCode(E_ExcCode));
	 MDU MDU (.clk(clk),.reset(reset),.inputA(E_inputA),.inputB(E_inputB),.type(E_type),.start(E_start),.outputB(E_outputB),.busy(E_busy),.Req(Req));
	 EM_Reg EM_Reg(.clk(clk),.reset(reset),.EM_WE(EM_WE),.EM_clear(EM_clear),.Req(Req),
	 .E_Instr(E_Instr),.E_PC(E_PC),.E_PCplus8(E_PCplus8),.E_outputA(E_fixedoutputA),.E_RD2(E_fixedRD2),.E_A3(E_A3),.E_ExcCode(E_fixedExcCode),.E_BD(E_BD),
	 .M_Instr(M_Instr),.M_PC(M_PC),.M_PCplus8(M_PCplus8),.M_outputA(M_outputA),.M_RD2(M_RD2),.M_A3(M_A3),.M_ExcCode(EM_ExcCode),.M_BD(M_BD));
	 
	 //M part
	 BE BE(.addr(M_Address),.data(M_WD_Mem),.type(M_type),.MemByteWrite(M_MemByteWrite),.fixed_data(M_fixedWD_Mem),.Req(Req));
	 DE DE(.addr(M_Address), .data(M_data), .type(M_type), .fixed_data(M_fixeddata));
	 Controller MController(.opcode(M_opcode),.funct(M_funct),.type(M_type),.t_rs(M_t_rs),.t_rt(M_t_rt),.t(M_t),.cpzfix(M_cpzfix),.cpzWrite(M_cpzWrite),.Instr(M_Instr));
	 MW_Reg MW_Reg(.clk(clk),.reset(reset),.Req(Req),.MW_WE(MW_WE),.MW_clear(MW_clear),
	 .M_Instr(M_Instr),.M_PC(M_PC),.M_PCplus8(M_PCplus8),.M_A3(M_A3),.M_outputA(M_fixedoutputA),.M_data(M_fixeddata),
	 .W_Instr(W_Instr),.W_PC(W_PC),.W_PCplus8(W_PCplus8),.W_A3(W_A3),.W_outputA(W_outputA),.W_data(W_data));
	 CP0 CP0 (.clk(clk),.reset(reset),.WE(M_cpzWrite),.addr(M_rd),.WD(M_fixedRD2),.data(M_outputC),
	 .VPC(M_PC),.BD(M_BD),.ExcCode(M_fixedExcCode),.HWInt(HWInt),.EXLclr(M_eret),.EPCout(EPC),.Req(Req));

	 //W part
	 
	 Controller WController(.opcode(W_opcode),.funct(W_funct),.MemtoReg(W_MemtoReg),.RegWrite(W_RegWrite),.PCtoReg(W_PCtoReg),.type(W_type),.t_rs(W_t_rs),.t_rt(W_t_rt),.t(W_t),.Instr(W_Instr));
	 
	 // mips

	assign D_fixedExcCode = (FD_ExcCode != 5'b00000) ? FD_ExcCode : D_ExcCode;

	assign E_fixedExcCode = (DE_ExcCode != 5'b00000) ? DE_ExcCode : E_ExcCode;

	assign M_fixedExcCode = EM_ExcCode;
	
	assign macroscopic_pc = M_PC;

	 
	 //F part
	 
	 assign i_inst_addr = F_PC;
	 assign F_Instr = i_inst_rdata; //IM
	 
	 assign m_data_addr = M_Address;
	 assign m_data_wdata = M_fixedWD_Mem;
	 assign m_data_byteen = M_MemByteWrite;
	 assign M_data = m_data_rdata; //DM
	 
	 assign m_inst_addr = M_PC;
	 assign w_grf_we = W_RegWrite;
	 assign w_grf_addr = W_A3;
	 assign w_grf_wdata = W_WD_Reg;
	 assign w_inst_addr = W_PC;
	 
	 assign F_ExcCode = ((F_PC[1:0] != 0) || !(F_PC >= 32'h00003000 && F_PC < 32'h00007000)) ? 4 : 0 ;
	 assign F_fixedInstr = (F_ExcCode) ? 0 : F_Instr;
	 
	 //change wire
	 assign F_PCplus8 = F_PC + 8;
	 
	 assign F_BD = (D_isjump) ? 1 : 0;
	 
	 assign F_PC = D_eret ? EPC : F_oldPC;

	 //D part
	 
	 assign D_opcode = D_Instr[31:26];
	 assign D_rs = D_Instr[25:21];
	 assign D_rt = D_Instr[20:16];
	 assign D_rd = D_Instr[15:11];
	 assign D_shamt = D_Instr[10:6];
	 assign D_funct = D_Instr[5:0];
	 assign D_imme16 = D_Instr[15:0];
	 assign D_imme26 = D_Instr[25:0];
	 
	 assign D_A1 = D_rs;
	 assign D_A2 = D_rt;
	 assign D_A3 = (D_Regra) ? 31 :
						(D_RegDst) ? D_rd : D_rt;
						
	 assign D_ismult = (D_type == 6'b010110 || D_type == 6'b010111 || D_type == 6'b011000 || D_type == 6'b011001 ||
							  D_type == 6'b011010 || D_type == 6'b011011 || D_type == 6'b011100 || D_type == 6'b011101) ? 1 : 0;
							  
	 assign D_isjump = (D_type == 6'b000111 || D_type == 6'b001000 || D_type == 6'b001001 ||
							  D_type == 6'b001010 || D_type == 6'b001011 || D_type == 6'b001100)	;					  

	 assign D_eret = (D_type == 6'b100010) ? 1 : 0;
	
	 assign E_opcode = E_Instr[31:26];
	 assign E_rs = E_Instr[25:21];
	 assign E_rt = E_Instr[20:16];
	 assign E_rd = E_Instr[15:11];
	 assign E_shamt = E_Instr[10:6];
	 assign E_funct = E_Instr[5:0];
	 assign E_imme16 = E_Instr[15:0];
	 assign E_imme26 = E_Instr[25:0];
	 
	 assign E_inputA = E_fixedRD1;
	 assign E_inputB = (E_ALUsrc) ? E_ext32 : E_fixedRD2;
	 
	 assign E_fixedoutputA = (E_mffix) ? E_outputB : E_outputA;
	 
	 //M part
	 assign M_opcode = M_Instr[31:26];
	 assign M_rs = M_Instr[25:21];
	 assign M_rt = M_Instr[20:16];
	 assign M_rd = M_Instr[15:11];
	 assign M_shamt = M_Instr[10:6];
	 assign M_funct = M_Instr[5:0];
	 assign M_imme16 = M_Instr[15:0];
	 assign M_imme26 = M_Instr[25:0];
	 
	 assign M_Address = M_outputA;
	 assign M_WD_Mem = M_fixedRD2;
	 
	 assign M_fixedoutputA = (M_cpzfix) ? M_outputC:M_outputA;

	 assign M_eret = (M_type == 6'b100010) ? 1 : 0;
	 
	 //W part
	 
	 assign W_opcode = W_Instr[31:26];
	 assign W_rs = W_Instr[25:21];
	 assign W_rt = W_Instr[20:16];
	 assign W_rd = W_Instr[15:11];
	 assign W_shamt = W_Instr[10:6];
	 assign W_funct = W_Instr[5:0];
	 assign W_imme16 = W_Instr[15:0];
	 assign W_imme26 = W_Instr[25:0];
	 
	 assign W_WD_Reg = (W_PCtoReg) ? W_PCplus8 :
							 (W_MemtoReg) ? W_data : W_outputA;
							 
	 //transfer and stall
	 assign D_fixedRD1 = (D_RD1_from_E_PCplus8) ? E_PCplus8 :
                        (D_RD1_from_M_PCplus8) ? M_PCplus8 :
                        (D_RD1_from_M) ? M_outputA :
                        (D_RD1_from_W) ? W_WD_Reg : D_RD1;
    assign D_fixedRD2 = (D_RD2_from_E_PCplus8) ? E_PCplus8 :
                        (D_RD2_from_M_PCplus8) ? M_PCplus8 :
                        (D_RD2_from_M) ? M_outputA :
                        (D_RD2_from_W) ? W_WD_Reg : D_RD2;
    assign E_fixedRD1 = (E_RD1_from_M_PCplus8) ? M_PCplus8 :
                        (E_RD1_from_M) ? M_outputA :
                        (E_RD1_from_W) ? W_WD_Reg : E_RD1;
    assign E_fixedRD2 = (E_RD2_from_M_PCplus8) ? M_PCplus8 :
                        (E_RD2_from_M) ? M_outputA :
                        (E_RD2_from_W) ? W_WD_Reg : E_RD2;
    assign M_fixedRD2 = (M_RD2_from_W) ? W_WD_Reg : M_RD2;
	 //fix data
	 
	 assign D_t_rsuse = D_t_rs;
    assign D_t_rtuse = D_t_rt;
    assign D_t_new = D_t;
	 
	 assign E_t_rsuse = (E_t_rs == 4'hf) ? 4'hf :
                       (E_t_rs >= 4'h1) ? (E_t_rs - 4'h1) : 4'h0;
    assign E_t_rtuse = (E_t_rt == 4'hf) ? 4'hf :
                       (E_t_rt >= 4'h1) ? (E_t_rt - 4'h1) : 4'h0;
    assign E_t_new = (E_t == 4'hf) ? 4'hf :
                     (E_t >= 4'h1) ? (E_t - 4'h1) : 4'h0;

    assign M_t_rsuse = (M_t_rs == 4'hf) ? 4'hf :
                       (M_t_rs >= 4'h2) ? (M_t_rs - 4'h2) : 4'h0;
    assign M_t_rtuse = (M_t_rt == 4'hf) ? 4'hf :
                       (M_t_rt >= 4'h2) ? (M_t_rt - 4'h2) : 4'h0;
    assign M_t_new = (M_t == 4'hf) ? 4'hf :
                     (M_t >= 4'h2) ? (M_t - 4'h2) : 4'h0;

    assign W_t_rsuse = (W_t_rs == 4'hf) ? 4'hf :
                       (W_t_rs >= 4'h3) ? (W_t_rs - 4'h3) : 4'h0;
    assign W_t_rtuse = (W_t_rt == 4'hf) ? 4'hf :
                       (W_t_rt >= 4'h3) ? (W_t_rt - 4'h3) : 4'h0;
    assign W_t_new = (W_t == 4'hf) ? 4'hf :
                     (W_t >= 4'h3) ? (W_t - 4'h3) : 4'h0;
	 // tuse and tnew
	 
	 assign E_isPCplus8 = (E_type == 6'b001010) || (E_type == 6'b001100);
	 assign M_isPCplus8 = (M_type == 6'b001010) || (M_type == 6'b001100);
	 
	 //pcplus8 when jal or jalr
	 
	 assign D_RD1_from_E_PCplus8 = (E_isPCplus8 && E_A3 != 5'b00000 && D_rs == E_A3 && D_t_rsuse != 4'hf && E_t_new != 4'hf && D_t_rsuse >= E_t_new) ? 1'b1 : 1'b0;
    assign D_RD2_from_E_PCplus8 = (E_isPCplus8 && E_A3 != 5'b00000 && D_rt == E_A3 && D_t_rtuse != 4'hf && E_t_new != 4'hf && D_t_rtuse >= E_t_new) ? 1'b1 : 1'b0;
    
    assign D_RD1_from_M_PCplus8 = (M_isPCplus8 && M_A3 != 5'b00000 && D_rs == M_A3 && D_t_rsuse != 4'hf && M_t_new != 4'hf && D_t_rsuse >= M_t_new) ? 1'b1 : 1'b0;
    assign D_RD2_from_M_PCplus8 = (M_isPCplus8 && M_A3 != 5'b00000 && D_rt == M_A3 && D_t_rtuse != 4'hf && M_t_new != 4'hf && D_t_rtuse >= M_t_new) ? 1'b1 : 1'b0;
    assign E_RD1_from_M_PCplus8 = (M_isPCplus8 && M_A3 != 5'b00000 && E_rs == M_A3 && E_t_rsuse != 4'hf && M_t_new != 4'hf && E_t_rsuse >= M_t_new) ? 1'b1 : 1'b0;
    assign E_RD2_from_M_PCplus8 = (M_isPCplus8 && M_A3 != 5'b00000 && E_rt == M_A3 && E_t_rtuse != 4'hf && M_t_new != 4'hf && E_t_rtuse >= M_t_new) ? 1'b1 : 1'b0;
    
    assign D_RD1_from_M = (~M_isPCplus8 && M_A3 != 5'b00000 && D_rs == M_A3 && D_t_rsuse != 4'hf && M_t_new != 4'hf && D_t_rsuse >= M_t_new) ? 1'b1 : 1'b0;
    assign D_RD2_from_M = (~M_isPCplus8 && M_A3 != 5'b00000 && D_rt == M_A3 && D_t_rtuse != 4'hf && M_t_new != 4'hf && D_t_rtuse >= M_t_new) ? 1'b1 : 1'b0;
    assign E_RD1_from_M = (~M_isPCplus8 && M_A3 != 5'b00000 && E_rs == M_A3 && E_t_rsuse != 4'hf && M_t_new != 4'hf && E_t_rsuse >= M_t_new) ? 1'b1 : 1'b0;
    assign E_RD2_from_M = (~M_isPCplus8 && M_A3 != 5'b00000 && E_rt == M_A3 && E_t_rtuse != 4'hf && M_t_new != 4'hf && E_t_rtuse >= M_t_new) ? 1'b1 : 1'b0;
    
    assign D_RD1_from_W = (W_A3 != 5'b00000 && D_rs == W_A3 && D_t_rsuse != 4'hf && W_t_new != 4'hf && D_t_rsuse >= W_t_new) ? 1'b1 : 1'b0;
    assign D_RD2_from_W = (W_A3 != 5'b00000 && D_rt == W_A3 && D_t_rtuse != 4'hf && W_t_new != 4'hf && D_t_rtuse >= W_t_new) ? 1'b1 : 1'b0;
    assign E_RD1_from_W = (W_A3 != 5'b00000 && E_rs == W_A3 && E_t_rsuse != 4'hf && W_t_new != 4'hf && E_t_rsuse >= W_t_new) ? 1'b1 : 1'b0;
    assign E_RD2_from_W = (W_A3 != 5'b00000 && E_rt == W_A3 && E_t_rtuse != 4'hf && W_t_new != 4'hf && E_t_rtuse >= W_t_new) ? 1'b1 : 1'b0;
    assign M_RD2_from_W = (W_A3 != 5'b00000 && M_rt == W_A3 && M_t_rtuse != 4'hf && W_t_new != 4'hf && M_t_rtuse >= W_t_new) ? 1'b1 : 1'b0;
	 
	 //transfer when
	 //1.isPCplus8?
	 //2.is reg 0 ?
	 //3.is the from and to reg the same?
	 //4.is t_use exist?
	 //5.is t_new exist?
	 //6.is t_use >= t_new?
	 
	 assign PC_WE = (D_stall && ~Req) ? 0 : 1;
	 assign FD_WE = (D_stall) ? 0 : 1;
	 assign DE_WE = 1;
	 assign EM_WE = 1;
	 assign MW_WE = 1;
	 
	 assign FD_clear = 0;
	 assign DE_clear = (D_stall) ? 1 : 0;
	 assign EM_clear = 0;
	 assign MW_clear = 0;
	 
	 //stall?
	 
	 assign D_stall = (E_A3 != 0 && D_rs == E_A3 && D_t_rsuse != 4'hf && E_t_new != 4'hf && D_t_rsuse < E_t_new) ? 1 :
                     (E_A3 != 0 && D_rt == E_A3 && D_t_rtuse != 4'hf && E_t_new != 4'hf && D_t_rtuse < E_t_new) ? 1 :
                     (M_A3 != 0 && D_rs == M_A3 && D_t_rsuse != 4'hf && M_t_new != 4'hf && D_t_rsuse < M_t_new) ? 1 :
                     (M_A3 != 0 && D_rt == M_A3 && D_t_rtuse != 4'hf && M_t_new != 4'hf && D_t_rtuse < M_t_new) ? 1 :
                     (W_A3 != 0 && D_rs == W_A3 && D_t_rsuse != 4'hf && W_t_new != 4'hf && D_t_rsuse < W_t_new) ? 1 :
                     (W_A3 != 0 && D_rt == W_A3 && D_t_rtuse != 4'hf && W_t_new != 4'hf && D_t_rtuse < W_t_new) ? 1 :
							(D_ismult && (E_start || E_busy)) ? 1 :
							(D_eret && E_type == 6'b011111 && E_rd == 5'b01110) ? 1 :
							(D_eret && M_type == 6'b011111 && M_rd == 5'b01110) ? 1 : 0;

endmodule
