module instruction_memory #(
	parameter DEPTH = 16
)(
	input logic [31:0] 	A,

	output logic [31:0]	Instr
);

logic [31:0] mem [DEPTH];

initial begin
	$readmemh("sim/rom.hex", mem);
end

assign Instr = mem[A];

endmodule
