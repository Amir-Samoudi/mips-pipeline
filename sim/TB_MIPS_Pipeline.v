`timescale 1ns/1ns
module TB_MIPS_Pipeline ();
    
    reg clk = 0, rst = 0;

    MIPS_Pipeline MIPS_Pipeline_inst (
        .clk(clk),
        .rst(rst)
    );

    always #5 clk = ~clk;

    initial begin
        #10
        rst = 1;
        #20;
        rst = 0;
        #400000 $stop;
    end
    
endmodule
