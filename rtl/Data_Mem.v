module Data_Mem (
    input clk, rst,
    input [31:0] adr,
    input [31:0] write_data,
    input MemWrite,
    input MemRead,
    output [31:0] read_data
);

    localparam MEM_SIZE = 1024; // 4 KB

    reg [31:0] memory [0 : MEM_SIZE - 1];

    integer i;
	initial begin
		for (i = 0; i < MEM_SIZE; i = i + 1)
			memory[i] = 32'b0;

		$readmemb("data_mem.txt",memory);
  	end

    always @(posedge clk) begin
        if (MemWrite) 
            memory[adr >> 2] <= write_data;
    end

    // integer i;
    // always @(posedge clk, posedge rst) begin
    //     if (rst) begin
    //         for (i = 0; i < MEM_SIZE; i = i + 1) begin
    //             memory[i] <= 32'b0;
    //         end
    //     end
    //     else if (MemWrite) 
    //         memory[adr >> 2] <= write_data;
    // end

    assign read_data = (MemRead) ? memory[adr >> 2] : 32'b0;
    
endmodule
