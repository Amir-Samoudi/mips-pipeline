module Instruction_Mem(
    input clk,rst,
    input [31:0] adr,
    output [31:0]instruction
);

	localparam MEM_SIZE = 1024;
	reg [31:0] mem_inst [0 : MEM_SIZE - 1];

	integer i;
	initial begin
		for (i = 0; i < MEM_SIZE; i = i + 1)
			mem_inst[i] = 32'b0;

		$readmemb("inst_mem.txt",mem_inst);
  	end

	assign instruction=mem_inst[adr>>2];

endmodule
