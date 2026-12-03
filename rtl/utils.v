module adder #(
    parameter WIDTH = 32
) (
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    output [WIDTH-1:0] sum
);
    assign sum = a + b;
    
endmodule

module mux2to1 #(
    parameter WIDTH = 32
) (
    input [WIDTH-1:0] in0,
    input [WIDTH-1:0] in1,
    input sel,
    output [WIDTH-1:0] out
);
    assign out = (sel == 1'b0) ? in0 :
                 (sel == 1'b1) ? in1 :
                 {WIDTH{1'b0}};

endmodule

module mux3to1 #(
    parameter WIDTH = 32
) (
    input [WIDTH-1:0] in0,
    input [WIDTH-1:0] in1,
    input [WIDTH-1:0] in2,
    input [1:0] sel,
    output [WIDTH-1:0] out
);
    assign out = (sel == 2'b00) ? in0 :
                 (sel == 2'b01) ? in1 :
                 (sel == 2'b10) ? in2 :
                 {WIDTH{1'b0}};

endmodule

module mux4to1 #(
    parameter WIDTH = 32
) (
    input [WIDTH-1:0] in0,
    input [WIDTH-1:0] in1,
    input [WIDTH-1:0] in2,
    input [WIDTH-1:0] in3,
    input [1:0] sel,
    output [WIDTH-1:0] out
);
    assign out = (sel == 2'b00) ? in0 :
                 (sel == 2'b01) ? in1 :
                 (sel == 2'b10) ? in2 :
                 (sel == 2'b11) ? in3 :
                 {WIDTH{1'b0}};

endmodule

module DFF #(
    parameter WIDTH = 32
) (
    input clk,
    input rst,
    input [WIDTH-1:0] d,
    output reg [WIDTH-1:0] q
);
    always @(posedge clk, posedge rst) begin
        if (rst)
            q <= {WIDTH{1'b0}};
        else
            q <= d;
    end

endmodule

module DFF_CE #(
    parameter WIDTH = 32
) (
    input clk,
    input rst,
    input clear,
    input enable,
    input [WIDTH-1:0] d,
    output reg [WIDTH-1:0] q
);
    always @(posedge clk, posedge rst) begin
        if (rst)
            q <= {WIDTH{1'b0}};
        else begin
            if (clear)
                q <= {WIDTH{1'b0}};
            else if (enable)
                q <= d;
        end
    end

endmodule

module DFF_Clear #(
    parameter WIDTH = 32
) (
    input clk,
    input rst,
    input clear,
    input [WIDTH-1:0] d,
    output reg [WIDTH-1:0] q
);
    always @(posedge clk, posedge rst) begin
        if (rst)
            q <= {WIDTH{1'b0}};
        else begin
            if (clear)
                q <= {WIDTH{1'b0}};
            else
                q <= d;
        end
    end
endmodule

