module register_file (
	input logic 		clk,
	input logic		rst_n,
	input logic [4:0]	A1,
	input logic [4:0]	A2,
	input logic [4:0]	A3,
	input logic [31:0]	WD3,
	input logic		WE3,

	output logic [31:0]	RD1,
	output logic [31:0]	RD2
);

logic [31:0] mem_reg [31];

assign RD1 = 	(A1 == 5'd0) ? 32'd0 :
		(WE3 && (A1 == A3)) ? WD3 : mem_reg[A1-5'd1];
assign RD2 = 	(A2 == 5'd0) ? 32'd0 :
		(WE3 && (A2 == A3)) ? WD3 : mem_reg[A2-5'd1];

always_ff @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin end
	else if ((WE3 == 1'b1) && (A3 != 5'd0)) begin
		mem_reg[A3-5'd1] <= WD3;
	end
end
endmodule
