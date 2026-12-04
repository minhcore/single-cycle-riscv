module alu (
	input logic [31:0] 			A,
	input logic [31:0]			B,
	input logic 				ALU_Control,

	output logic [31:0]			ALU_Result,
	output logic				zero
);

localparam logic ADD = 1'b1;
localparam logic SUB = 1'b0;

assign zero = (ALU_Result == 32'd0);

always_comb begin
	case(ALU_Control)
		ADD: ALU_Result = A + B;
		SUB: ALU_Result = A - B;
		default: ALU_Result = 32'd0;
	endcase
end

endmodule
