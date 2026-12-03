// ALU Opcodes
`define ADD 4'b0000
`define ADDU 4'b0001
`define SUB 4'b0010
`define SUBU 4'b0011
`define AND 4'b0100
`define OR 4'b0101
`define XOR 4'b0110
`define NOR 4'b0111

`define SLT 4'b1010
`define SLTU 4'b1011

`define SLL 4'b1100
`define SRL 4'b1110
`define SRA 4'b1111

module ALU( 
    input [31:0] data1, data2,
    input [3:0] AluCtrl,
    output reg [31:0] alu_result,
    output zero_flag
);
	reg co;
	always@(AluCtrl, data1, data2) begin
		alu_result = 32'b0;
		co = 1'b0;
		case (AluCtrl)
			`ADD, `ADDU:	{co, alu_result} = data1 + data2;
			`SUB, `SUBU:	{co, alu_result} = data1 - data2;
			`AND:	alu_result = data1 & data2;
			`OR:	alu_result = data1 | data2;
			`XOR:	alu_result = data1 ^ data2;
			`NOR:	alu_result = ~(data1 | data2);
			`SLT:	alu_result = ($signed(data1) < $signed(data2)) ? 32'b1 : 32'b0;
			`SLTU:	alu_result = ($unsigned(data1) < $unsigned(data2)) ? 32'b1 : 32'b0;
			`SLL:   alu_result = data2 << data1[4:0];
			`SRL:   alu_result = data2 >> data1[4:0];
			`SRA:   alu_result = $signed(data2) >>> data1[4:0];
			default: alu_result = 32'b0;
		endcase
	end
	assign zero_flag = (alu_result == 32'b0) ? 1'b1 : 1'b0;
endmodule
