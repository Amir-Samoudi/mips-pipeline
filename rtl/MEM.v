module MEM (
    input clk, rst,
    input [31:0] PC,
    input [31:0] write_adr,
    input [31:0] write_data,
    input MemWrite,
    input MemRead,
    input [1:0] WBSrc,
    output [31:0] writeBack_data
);
    wire [31:0] mem_read_data;

    // Data Memory
    Data_Mem DM_inst (
        .clk(clk),
        .rst(rst),
        .adr(write_adr),
        .write_data(write_data),
        .MemWrite(MemWrite),
        .MemRead(MemRead),
        .read_data(mem_read_data)
    );

    mux3to1 #(32) WB_mux_inst (
        .in0(write_adr),
        .in1(mem_read_data),
        .in2(PC),
        .sel(WBSrc),
        .out(writeBack_data)
    );
    
endmodule
