module MIPS_Pipeline (
    input clk, rst
);

    //
    wire stall;
    wire IFIDWrite;
    wire PCWrite;
    wire Flush_EXE;
    // IF Stage
    wire [31:0] br_adr, ret_adr, j_adr;
    wire [31:0] PC_out_IF, instruction_out_IF;

    // IF Reg Stage
    wire [31:0] PC_IF_Reg, Instruction_IF_Reg;

    // ID Stage
    wire [31:0] alu_src1, alu_src2;
    wire [31:0] rd2_ID;
    wire [31:0] imm_extended;
    wire [4:0] WB_adr_out_ID;
    wire [1:0] PCSrc_ID;
    wire branch_eq_ID;
    wire branch_ne_ID;
    wire MemRead_ID;
    wire MemWrite_ID;
    wire RegWrite_ID;
    wire [1:0] WBSrc_ID;
    wire [3:0] AluCtrl_ID;
    wire IRSrc_D_ID;
    wire IRSrc_E_ID;

    // ID Reg Stage
    wire [31:0] PC_ID_Reg;
    wire [31:0] alu_src1_Reg, alu_src2_Reg;
    wire [31:0] rd2_ID_Reg;
    wire [31:0] imm_extended_Reg;
    wire [4:0] WB_adr_out_ID_Reg;
    wire branch_eq_ID_Reg;
    wire branch_ne_ID_Reg;
    wire MemRead_ID_Reg;
    wire MemWrite_ID_Reg;
    wire RegWrite_ID_Reg;
    wire [1:0] WBSrc_ID_Reg;
    wire [3:0] AluCtrl_ID_Reg;
    // Forwarding
    wire [1:0] ASrc, BSrc;
    wire [4:0] rs_D, rt_D;
    wire re1_D, re2_D;

    // EXE Stage
    wire zero_flag;
    wire [31:0] alu_result_exe;

    // EXE Reg Stage
    wire [31:0] PC_EXE_Reg;
    wire [31:0] rd2_EXE_Reg;
    wire [31:0] alu_result_EXE_Reg;
    wire [4:0] WB_adr_out_EXE_Reg;
    wire MemRead_EXE_Reg;
    wire MemWrite_EXE_Reg;
    wire RegWrite_EXE_Reg;
    wire [1:0] WBSrc_EXE_Reg;

    // MEM Stage
    wire [31:0] wb_data_MEM;

    // WB Stage
    wire [31:0] wb_data;
    wire [4:0] wb_adr;
    wire wb_en;


    // IF
    IF IF_inst(
        .clk(clk),
        .rst(rst),
        .PCSrc(PCSrc_ID),
        .PCWrite(PCWrite),
        .IRSrc_D(IRSrc_D_ID),
        .br_adr(br_adr),
        .ret_adr(ret_adr),
        .j_adr(j_adr),
        .PC_out(PC_out_IF),
        .instruction_out(instruction_out_IF)
    );

    // IF Reg
    DFF_CE #(.WIDTH(64)) IF_Reg_inst (
        .clk(clk),
        .rst(rst),
        .clear(1'b0),
        .enable(IFIDWrite),    // freeze IF/ID on stall
        .d({PC_out_IF, instruction_out_IF}),
        .q({PC_IF_Reg, Instruction_IF_Reg})
    );

    // ID
    ID ID_inst(
        .clk(clk),
        .rst(rst),
        .instruction(Instruction_IF_Reg),
        .PC(PC_IF_Reg),
        .wb_data_in(wb_data),
        .wb_adr_in(wb_adr),
        .wb_en_in(wb_en),
        .zero_flag(zero_flag),
        .BEQ_exe(branch_eq_ID_Reg),
        .BNE_exe(branch_ne_ID_Reg),
        .j_adr(j_adr),
        .ret_adr(ret_adr),
        .alu_src1(alu_src1),
        .alu_src2(alu_src2),
        .rd2_out(rd2_ID),
        .imm_extended(imm_extended),
        .WB_adr_out(WB_adr_out_ID),
        // Control Signals
        .PCSrc(PCSrc_ID),
        .branch_eq(branch_eq_ID),
        .branch_ne(branch_ne_ID),
        .MemRead(MemRead_ID),
        .MemWrite(MemWrite_ID),
        .RegWrite(RegWrite_ID),
        .WBSrc(WBSrc_ID),
        .AluCtrl(AluCtrl_ID),
        .IRSrc_D(IRSrc_D_ID),
        .IRSrc_E(IRSrc_E_ID),
        // Forwarding
        .ASrc(ASrc),
        .BSrc(BSrc),
        .ALU_result(alu_result_exe),
        .wb_data_MEM(wb_data_MEM),
        .wb_data_WB(wb_data),
        .rs_D(rs_D),
        .rt_D(rt_D),
        .re1_D(re1_D),
        .re2_D(re2_D)
    );

    // ID Reg
    DFF_Clear #(
        .WIDTH(32*5 + 5 + 1 + 1 + 1 + 1 + 1 + 2 + 4)
    ) ID_Reg_inst (
        .clk(clk),
        .rst(rst),
        .clear(Flush_EXE), // Flush
        .d({PC_IF_Reg, alu_src1, alu_src2, rd2_ID, imm_extended, WB_adr_out_ID,
            branch_eq_ID, branch_ne_ID, MemRead_ID, MemWrite_ID, RegWrite_ID,
            WBSrc_ID, AluCtrl_ID}),
        .q({PC_ID_Reg, alu_src1_Reg, alu_src2_Reg, rd2_ID_Reg, imm_extended_Reg, WB_adr_out_ID_Reg,
            branch_eq_ID_Reg, branch_ne_ID_Reg, MemRead_ID_Reg, MemWrite_ID_Reg, RegWrite_ID_Reg,
            WBSrc_ID_Reg, AluCtrl_ID_Reg})
    );

    // EXE
    EXE EXE_inst(
        .PC(PC_ID_Reg),
        .alu_src1(alu_src1_Reg),
        .alu_src2(alu_src2_Reg),
        .imm_extended(imm_extended_Reg),
        .AluCtrl(AluCtrl_ID_Reg),
        .zero_flag(zero_flag),
        .alu_result(alu_result_exe),
        .br_adr(br_adr)
    );

    // EXE Reg
    DFF #(
        .WIDTH(32*3 + 5 + 1 + 1 + 1 + 2)
    ) EXE_Reg_inst (
        .clk(clk),
        .rst(rst),
        .d({PC_ID_Reg, rd2_ID_Reg, alu_result_exe,
            WB_adr_out_ID_Reg, MemRead_ID_Reg, MemWrite_ID_Reg,
            RegWrite_ID_Reg, WBSrc_ID_Reg}),

        .q({PC_EXE_Reg, rd2_EXE_Reg, alu_result_EXE_Reg,
            WB_adr_out_EXE_Reg, MemRead_EXE_Reg, MemWrite_EXE_Reg,
            RegWrite_EXE_Reg, WBSrc_EXE_Reg})
    );

    // MEM
    MEM MEM_inst (
        .clk(clk),
        .rst(rst),
        .PC(PC_EXE_Reg),
        .write_adr(alu_result_EXE_Reg),
        .write_data(rd2_EXE_Reg),
        .MemWrite(MemWrite_EXE_Reg),
        .MemRead(MemRead_EXE_Reg),
        .WBSrc(WBSrc_EXE_Reg),
        .writeBack_data(wb_data_MEM)
    );

    // MEM Reg
    DFF #(
        .WIDTH(32 + 5 + 1)
    ) MEM_Reg_inst (
        .clk(clk),
        .rst(rst),
        .d({wb_data_MEM, WB_adr_out_EXE_Reg, RegWrite_EXE_Reg}),
        .q({wb_data, wb_adr, wb_en})
    );


    // Forwarding Unit
    Forwarding_Unit forward_unit(
        .rs_D(rs_D),
        .rt_D(rt_D),
        .re1_D(re1_D),
        .re2_D(re2_D),

        .we_E(RegWrite_ID_Reg),
        .wDest_E(WB_adr_out_ID_Reg),
        .we_M(RegWrite_EXE_Reg),
        .wDest_M(WB_adr_out_EXE_Reg),
        .we_W(wb_en),
        .wDest_W(wb_adr),

        .ASrc(ASrc),
        .BSrc(BSrc)
    );

    // Hazard Unit
    Hazard_Unit Hazard_Unit(
        .rs_D(rs_D),
        .rt_D(rt_D),
        .re1_D(re1_D),
        .re2_D(re2_D),
        .wDest_EXE(WB_adr_out_ID_Reg),
        .MemRead_EXE(MemRead_ID_Reg),
        .stall(stall)
    );


    assign IFIDWrite = ~stall;
    assign PCWrite = ~stall;
    assign Flush_EXE = IRSrc_E_ID | stall;

endmodule
