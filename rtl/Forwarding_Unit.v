module Forwarding_Unit (
    input  [4:0] rs_D,
    input  [4:0] rt_D,
    input        re1_D,
    input        re2_D,

    input        we_E,
    input  [4:0] wDest_E,

    input        we_M,
    input  [4:0] wDest_M,

    input        we_W,
    input  [4:0] wDest_W,

    output reg [1:0] ASrc,
    output reg [1:0] BSrc
);

    wire matchE_rs = we_E && (wDest_E != 5'd0) && (wDest_E == rs_D);
    wire matchM_rs = we_M && (wDest_M != 5'd0) && (wDest_M == rs_D);
    wire matchW_rs = we_W && (wDest_W != 5'd0) && (wDest_W == rs_D);

    wire matchE_rt = we_E && (wDest_E != 5'd0) && (wDest_E == rt_D);
    wire matchM_rt = we_M && (wDest_M != 5'd0) && (wDest_M == rt_D);
    wire matchW_rt = we_W && (wDest_W != 5'd0) && (wDest_W == rt_D);

    always @(*) begin
        ASrc = 2'b00;
        BSrc = 2'b00;

        if (re1_D && (rs_D != 5'd0)) begin
            if (matchE_rs)      ASrc = 2'b01;  // EX
            else if (matchM_rs) ASrc = 2'b10;  // MEM
            else if (matchW_rs) ASrc = 2'b11;  // WB
        end

        if (re2_D && (rt_D != 5'd0)) begin
            if (matchE_rt)      BSrc = 2'b01;  // EX
            else if (matchM_rt) BSrc = 2'b10;  // MEM
            else if (matchW_rt) BSrc = 2'b11;  // WB
        end
    end
endmodule
