// Opcode
`define RT    6'b000000
`define J     6'b000010
`define JAL   6'b000011
`define ADDI  6'b001000
`define ADDIU 6'b001001
`define SLTI  6'b001010
`define SLTIU 6'b001011
`define ANDI  6'b001100
`define ORI   6'b001101
`define XORI  6'b001110
`define LUI	  6'b001111
`define	LW    6'b100011
`define SW    6'b101011
`define	BEQ   6'b000100
`define	BNE   6'b000101

// Func
`define jr 6'b001000
`define jalr 6'b001001

// ALU Controls
`define ALU_ADD 4'b0000
`define ALU_ADDU 4'b0001
`define ALU_SUB 4'b0010
`define ALU_SUBU 4'b0011
`define ALU_AND 4'b0100
`define ALU_OR 4'b0101
`define ALU_XOR 4'b0110
`define ALU_NOR 4'b0111
`define ALU_SLT 4'b1010
`define ALU_SLTU 4'b1011
`define ALU_SLL 4'b1010
`define ALU_SRL 4'b1110
`define ALU_SRA 4'b1111


module Controller(
	input [5:0] opcode,
	input [5:0] func,
	input zero_flag,
	input BEQ_exe,           // BEQ signal from EXE stage
	input BNE_exe,			 // BNE signal from EXE stage
	output reg [1:0] PCSrc,      // 00: PC+4, 01: j_adr, 10: ret_adr, 11: branch_adr
	output reg [1:0] RegDst, // 00: rd, 01: rt, 10: 31
	output reg AluSrcA,      // 0: rd1, 1: shamt
	output reg AluSrcB,      // 0: rd2, 1: imm_extended
	output reg branch_eq,
	output reg branch_ne,
	output reg ExtSel,	     // 0: sign-extend, 1: zero-extend 
	output reg MemRead,
	output reg MemWrite,
	output reg RegWrite,
	output reg [1:0] WBSrc,  // 00: alu_result, 01: mem_data, 10: PC+4
	output reg [3:0] AluCtrl,
	output reg IRSrc_D,          // 0: instruction, 1: nop
	output reg IRSrc_E,		     // 0: instruction, 1: nop
	output re1_D, re2_D
);

	always @(opcode, func, zero_flag, BEQ_exe, BNE_exe) begin
		RegDst = 2'b00;
		AluSrcA = 0;
		AluSrcB = 0;
		ExtSel = 0;
		MemRead = 0;
		MemWrite = 0;
		RegWrite = 0;
		WBSrc = 2'b00;
		AluCtrl = 4'b0000;
		branch_eq = 0;
		branch_ne = 0;
		PCSrc = 2'b00;
		IRSrc_D = 0;
		IRSrc_E = 0;
		case (opcode)
			`RT: begin
				RegDst = 2'b00;
				RegWrite = 1;
				AluSrcA = 0;
				AluSrcB = 0;
				WBSrc = 2'b00;
				if (func[5:4] == 2'b10) begin
					AluCtrl = func[3:0];
				end
				else if (func[5:2] == 4'b0000) begin // SLL, SRL, SRA
					AluSrcA = 1;
					AluCtrl = {2'b11, func[1:0]};
				end
				else if (func[5:2] == 4'b0001) begin // SLLV, SRLV, SRAV
					AluCtrl = {2'b11, func[1:0]};
				end
				else if (func == `jr) begin // JR
					RegWrite = 0;
					PCSrc = 2'b10;
					IRSrc_D = 1;
				end
				else if (func == `jalr) begin // JALR
					RegDst = 2'b10;
					WBSrc = 2'b10;
					PCSrc = 2'b10;
					IRSrc_D = 1;
				end
			end
			`ADDI, `ADDIU: begin
				RegDst = 2'b01;
				AluSrcB = 1;
				RegWrite = 1;
				AluCtrl = `ALU_ADD;
			end
			`SLTI, `SLTIU: begin
				RegDst = 2'b01;
				AluSrcB = 1;
				RegWrite = 1;
				AluCtrl = opcode[3:0];
			end
			`ANDI, `ORI, `XORI: begin
				RegDst = 2'b01;
				AluSrcB = 1;
				RegWrite = 1;
				AluCtrl = {1'b0, opcode[2:0]};
			end
			`LUI: begin
				RegDst = 2'b01;
				AluSrcB = 1;
				RegWrite = 1;
				ExtSel = 1;
				AluCtrl = `ALU_ADD;
			end
			`LW: begin
				RegDst = 2'b01;
				AluSrcB = 1;
				RegWrite = 1;
				MemRead = 1;
				WBSrc = 2'b01;
				AluCtrl = `ALU_ADD;
			end
			`SW: begin
				AluSrcB = 1;
				MemWrite = 1;
				AluCtrl = `ALU_ADD;
			end
			`BEQ: begin
				branch_eq = 1;
				AluSrcA = 0;
				AluSrcB = 0;
				AluCtrl = `ALU_SUB;
			end
			`BNE: begin
				branch_ne = 1;
				AluSrcA = 0;
				AluSrcB = 0;
				AluCtrl = `ALU_SUB;
			end
			`J, `JAL: begin
				if (opcode == `JAL) begin
					RegDst = 2'b10;
					WBSrc = 2'b10;
					RegWrite = 1;
				end
				PCSrc = 2'b01;
				IRSrc_D = 1;
			end
			
			default:;
		endcase

		if ((BEQ_exe && zero_flag)||(BNE_exe && !zero_flag)) begin
			PCSrc = 2'b11;
			IRSrc_D = 1;
			IRSrc_E = 1;
		end
	end


	wire isRT   = (opcode == `RT);
	wire isJR   = isRT && (func == `jr);
	wire isJALR = isRT && (func == `jalr);

	assign re1_D =
	    isRT ||
	    (opcode == `ADDI)  ||
	    (opcode == `ADDIU) ||
	    (opcode == `SLTI)  ||
	    (opcode == `SLTIU) ||
	    (opcode == `ANDI)  ||
	    (opcode == `ORI)   ||
	    (opcode == `XORI)  ||
	    (opcode == `LW)    ||
	    (opcode == `SW)    ||
	    (opcode == `BEQ)   ||
	    (opcode == `BNE);

	assign re2_D =
	    ((isRT) && !isJR && !isJALR) ||
	    (opcode == `SW)  ||
	    (opcode == `BEQ) ||
	    (opcode == `BNE);


endmodule

