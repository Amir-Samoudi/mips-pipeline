module Hazard_Unit (
    input  [4:0] rs_D,
    input  [4:0] rt_D,
    input re1_D,
    input re2_D,
    input  [4:0] wDest_EXE,
    input        MemRead_EXE,
    output       stall
);
    assign stall = MemRead_EXE &&
                   (wDest_EXE != 5'd0) &&
                   (((wDest_EXE == rs_D) && re1_D) || ((wDest_EXE == rt_D) && re2_D));
endmodule
