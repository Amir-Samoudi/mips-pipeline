module EXE (
    input [31:0] PC,
    input [31:0] alu_src1, alu_src2,
    input [31:0] imm_extended,
    input [3:0] AluCtrl,
    output zero_flag,
    output [31:0] alu_result,
    output [31:0] br_adr
);

    // Branch Address
    adder #(32) br_adder_inst (
        .a(PC),
        .b(imm_extended << 2),
        .sum(br_adr)
    );

    // ALU
    ALU ALU_inst ( 
        .data1(alu_src1),
        .data2(alu_src2),
        .AluCtrl(AluCtrl),
        .alu_result(alu_result),
        .zero_flag(zero_flag)
    );
    
endmodule
