module data_memory #(
	parameter DEPTH = 16
)(
	input logic clk,
	input logic rst_n,
	input logic [31:0]	A,
	input logic [31:0]	WD,
	input logic		WE,

	output logic [31:0]	RD
);

localparam addr_index = $clog2(DEPTH);

logic [31:0] mem [DEPTH];

always_ff @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin
		RD <= 32'd0;       	
	end else if (WE) begin
		mem[A[addr_index + 1 : 2]] <= WD;
	end else begin
		RD <= mem[A[addr_index + 1 : 2]];
	end
end

endmodule
