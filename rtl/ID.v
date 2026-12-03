module ID (
    input clk, rst,
    input [31:0] instruction, PC,
    input [31:0] wb_data_in,
    input [4:0] wb_adr_in,
    input wb_en_in,
    input zero_flag,
    input BEQ_exe,
    input BNE_exe,
    // Outputs
    output [31:0] j_adr, ret_adr,
    output [31:0] alu_src1, alu_src2,
    output [31:0] rd2_out,
    output [31:0] imm_extended,
    output [4:0] WB_adr_out,
    // Control SIgnals
    output [1:0] PCSrc,
    output branch_eq,
    output branch_ne,
    output MemRead,
    output MemWrite,
    output RegWrite,
    output [1:0] WBSrc,
    output [3:0] AluCtrl,
    output IRSrc_D,
    output IRSrc_E,
    // Forwarding Signals
    input [1:0] ASrc,
    input [1:0] BSrc,
    input [31:0] ALU_result,
    input [31:0] wb_data_MEM,
    input [31:0] wb_data_WB,
    output [4:0] rs_D,
    output [4:0] rt_D,
    output re1_D,
    output re2_D
);

    // Instruction
    wire [5:0] opcode, func;
    wire [15:0] imm;
    wire [4:0] rs, rt, rd;
    wire [25:0] inst_index;
    wire [4:0] sa;

    // Register File
    wire [31:0] rd1_RF, rd2_RF;
    wire [31:0] rd1, rd2;

    wire [31:0] shift_amount;

    // Control Signals
    wire [1:0] RegDst;
    wire ALUSrcA, ALUSrcB;
    wire ExtSel;

	assign opcode = instruction[31:26];
    assign func = instruction[5:0];
    assign imm = instruction[15:0];
    assign rs = instruction[25:21];
    assign rt = instruction[20:16];
    assign rd = instruction[15:11];
    assign inst_index = instruction[25:0];
    assign sa = instruction[10:6];
    assign imm_extended = (ExtSel) ? {imm, 16'b0} : {{16{imm[15]}}, imm};
    assign shift_amount = {27'b0, sa};
    
    assign j_adr = {PC[31:28], inst_index, 2'b00};
    assign ret_adr = rd1;
    assign rd2_out = rd2;

    assign rs_D = rs;
    assign rt_D = rt;

    // Register File
    Register_File RF_inst(
        .clk(clk),
        .rst(rst),
        .write_en(wb_en_in),
        .read_adr1(rs),
        .read_adr2(rt),
        .write_adr(wb_adr_in),
        .write_data(wb_data_in),
	    .read_data1(rd1_RF), 
        .read_data2(rd2_RF)
    );

    // Forwarding Mux A
    mux4to1 #(32) forward_mux_A_inst (
        .in0(rd1_RF),
        .in1(ALU_result),
        .in2(wb_data_MEM),
        .in3(wb_data_WB),
        .sel(ASrc),
        .out(rd1)
    );

    // Forwarding Mux B
    mux4to1 #(32) forward_mux_B_inst (
        .in0(rd2_RF),
        .in1(ALU_result),
        .in2(wb_data_MEM),
        .in3(wb_data_WB),
        .sel(BSrc),
        .out(rd2)
    );

    // ALU Source1 Mux
    mux2to1 #(32) ALUSrc1_Mux (
        .in0(rd1),
        .in1(shift_amount),
        .sel(ALUSrcA),
        .out(alu_src1)
    );

    // ALU Source2 Mux
    mux2to1 #(32) ALUSrc2_Mux (
        .in0(rd2),
        .in1(imm_extended),
        .sel(ALUSrcB),
        .out(alu_src2)
    );

    // RF WB Mux
    mux3to1 #(5) RF_WB_ADR_Mux (
        .in0(rd),
        .in1(rt),
        .in2(5'd31),
        .sel(RegDst),
        .out(WB_adr_out)
    );

    // Controller
    Controller CU_inst(
	.opcode(opcode),
	.func(func),
	.zero_flag(zero_flag),
	.BEQ_exe(BEQ_exe),
    .BNE_exe(BNE_exe),
	.PCSrc(PCSrc),
	.RegDst(RegDst),
	.AluSrcA(ALUSrcA),
	.AluSrcB(ALUSrcB),
	.branch_eq(branch_eq),
    .branch_ne(branch_ne),
    .ExtSel(ExtSel),
	.MemRead(MemRead),
	.MemWrite(MemWrite),
	.RegWrite(RegWrite),
	.WBSrc(WBSrc),
	.AluCtrl(AluCtrl),
	.IRSrc_D(IRSrc_D),
	.IRSrc_E(IRSrc_E),
    .re1_D(re1_D),
    .re2_D(re2_D)
);




endmodule
