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

logic [31:0] mem [DEPTH];

assign RD = (rst_n == 1'b0) ? 32'd0 : mem[A];

always_ff @(posedge clk or negedge rst_n) begin
	if ((rst_n != 1'b0) && (WE == 1'b1)) begin
		mem[A] = WD;
	end
end

endmodule
