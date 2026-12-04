module instruction_memory #(
	parameter DEPTH = 16
)(
	input logic [31:0] 	A,

	output logic [31:0]	Instr
);

localparam addr_index = $clog2(DEPTH);

logic [31:0] mem [DEPTH];

initial begin
	$readmemh("sim/rom.hex", mem);
end

assign Instr = mem[A[addr_index + 1 : 2]];

endmodule
