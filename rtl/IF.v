module IF (
    input clk, rst,
    input [1:0] PCSrc,
    input PCWrite,
    input IRSrc_D,
    input [31:0] br_adr, ret_adr, j_adr,
    output [31:0] PC_out, instruction_out
);

    wire [31:0] PC_in, PC_reg, next_PC, instruction;

    assign PC_out = next_PC;

    // DFF #(32) PC_inst (.clk(clk), .rst(rst), .d(PC_in), .q(PC_reg));

    DFF_CE #(32) PC_inst (
        .clk(clk), .rst(rst),
        .clear(1'b0),
        .enable(PCWrite),
        .d(PC_in),
        .q(PC_reg)
    );

    adder #(32) PC_adder_inst (.a(PC_reg), .b(32'd4), .sum(next_PC));

    mux4to1 #(32) PC_mux_inst (
        .in0(next_PC),
        .in1(j_adr),
        .in2(ret_adr),
        .in3(br_adr),
        .sel(PCSrc),
        .out(PC_in)
    );

    // instruction Mem
    Instruction_Mem Intruction_mem(
        .clk(clk),
        .rst(rst),
        .adr(PC_reg),
        .instruction(instruction)
    );

    mux2to1 #(32) instruction_mux_inst (
        .in0(instruction),
        .in1(32'b0),
        .sel(IRSrc_D),
        .out(instruction_out)
    );
    
endmodule
