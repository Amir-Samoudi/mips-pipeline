module Register_File(
    input clk,rst,
    input write_en,
    input [4:0] read_adr1, read_adr2,
    input [4:0] write_adr,
    input [31:0] write_data,
	output [31:0] read_data1, read_data2
);

	reg [31:0] register[0:31];
	integer i;
	always@(posedge clk, posedge rst) begin
		if(rst) begin
			for(i=0; i<32; i=i+1) register[i]<=32'b0;
		end
		else begin
			if(write_en & ~(write_adr == 5'b0)) 
                register[write_adr]<=write_data;
		end
	end

	assign read_data1 = register[read_adr1];
	assign read_data2 = register[read_adr2];
endmodule
