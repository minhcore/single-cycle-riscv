module alu_decoder (
	input logic [1:0] 	ALU_Op,
	input logic [2:0] 	funct3,
	input logic [6:0]	funct7,

	output logic 		ALU_Control
);

// parameter for ALU Opcode
localparam logic [1:0] LOAD_STORE_ALU 	= 2'b00;
localparam logic [1:0] I_TYPE_ALU 	= 2'b01;
localparam logic [1:0] R_TYPE_ALU	= 2'b10;
localparam logic [1:0] B_TYPE_ALU	= 2'b11;

// parameter for ALU Control (Operation)
localparam logic ADD = 1'b1;
localparam logic SUB = 1'b0;

// parameter for funct3 of Instructions
localparam logic [2:0] F3_LW 	= 3'b010;
localparam logic [2:0] F3_ADDI 	= 3'b000;
localparam logic [2:0] F3_SW	= 3'b010;
localparam logic [2:0] F3_ADD	= 3'b000;
localparam logic [2:0] F3_SUB 	= 3'b000;
localparam logic [2:0] F3_BEQ	= 3'b000;

// parameter for funct7 of Instructions
localparam logic [6:0] F7_ADD	= 7'b000_0000;
localparam logic [6:0] F7_SUB	= 7'b010_0000;
localparam logic [6:0] F7_X	= 7'b???_????;

always_comb begin
	casez({ALU_Op, funct3, funct7})
		{LOAD_STORE_ALU, F3_LW, F7_X}: ALU_Control = ADD;
		{I_TYPE_ALU, F3_ADDI, F7_X}: ALU_Control = ADD;
		{R_TYPE_ALU, F3_ADD, F7_ADD}: ALU_Control = ADD;
		{R_TYPE_ALU, F3_SUB, F7_SUB}: ALU_Control = SUB;
		{B_TYPE_ALU, F3_BEQ, F7_X}: ALU_Control = SUB;
		default: ALU_Control = 1'b0;
	endcase
end

endmodule
