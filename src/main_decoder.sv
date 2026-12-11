module main_decoder (
	input [6:0]		Op,

	output logic 		Jump,
	output logic		Branch,
	output logic [2:0]	Imm_Src,
	output logic 		ALU_Src,
	output logic [1:0]	Rd_Src,
	output logic 		WE3,
	output logic		WE,
	output logic [1:0]	ALU_Op
);
// parameter for Opcode
localparam logic [6:0] LOAD_I_TYPE_OP 	= 7'b000_0011;
localparam logic [6:0] COMPUTE_I_TYPE_OP= 7'b001_0011;
localparam logic [6:0] S_TYPE_OP	= 7'b010_0011;
localparam logic [6:0] R_TYPE_OP	= 7'b011_0011;
localparam logic [6:0] B_TYPE_OP	= 7'b110_0011;
localparam logic [6:0] J_TYPE_OP	= 7'b110_1111;

// parameter for Immediate Decoder (Extend module)
localparam logic [2:0] R_TYPE_IM = 3'b000;
localparam logic [2:0] I_TYPE_IM = 3'b001;
localparam logic [2:0] S_TYPE_IM = 3'b010;
localparam logic [2:0] B_TYPE_IM = 3'b011;
localparam logic [2:0] J_TYPE_IM = 3'b100;

// parameter for ALU Opcode
localparam logic [1:0] LOAD_STORE_ALU 	= 2'b00;
localparam logic [1:0] I_TYPE_ALU	= 2'b01;
localparam logic [1:0] R_TYPE_ALU 	= 2'b10;
localparam logic [1:0] B_TYPE_ALU	= 2'b11;

always_comb begin
	case(Op)
		LOAD_I_TYPE_OP: begin	
			Jump	= 1'b0;
			Branch 	= 1'b0;
			Imm_Src = I_TYPE_IM;
			ALU_Src = 1'b1;
			Rd_Src 	= 2'b01;
			WE3 	= 1'b1;
			WE 	= 1'b0;
			ALU_Op 	= LOAD_STORE_ALU;
		end

		COMPUTE_I_TYPE_OP: begin
			Jump	= 1'b0;
			Branch 	= 1'b0;
			Imm_Src = I_TYPE_IM;
			ALU_Src = 1'b1;
			Rd_Src 	= 2'b00;
			WE3 	= 1'b1;
			WE 	= 1'b0;
			ALU_Op 	= I_TYPE_ALU; 
		end

		S_TYPE_OP: begin
			Jump	= 1'b0;
			Branch 	= 1'b0;
			Imm_Src = S_TYPE_IM;
			ALU_Src = 1'b1;
			Rd_Src 	= 2'b00; // X
			WE3 	= 1'b0;
			WE 	= 1'b1;
			ALU_Op 	= LOAD_STORE_ALU;
		end

		R_TYPE_OP: begin
			Jump	= 1'b0;
			Branch 	= 1'b0;
			Imm_Src = R_TYPE_IM;
			ALU_Src = 1'b0;
			Rd_Src 	= 2'b00;
			WE3 	= 1'b1;
			WE 	= 1'b0;
			ALU_Op 	= R_TYPE_ALU;
		end

		B_TYPE_OP: begin
			Jump	= 1'b0;
			Branch 	= 1'b1;
			Imm_Src = B_TYPE_IM;
			ALU_Src = 1'b0;
			Rd_Src 	= 2'b00; // X
			WE3 	= 1'b0;
			WE 	= 1'b0;
			ALU_Op 	= B_TYPE_ALU;
		end

		J_TYPE_OP: begin
			Jump 	= 1'b1;
			Branch	= 1'b0;
			Imm_Src = 3'b100;
			ALU_Src	= 1'b0; // X
			Rd_Src 	= 2'b10;
			WE3	= 1'b1;
			WE	= 1'b0;
			ALU_Op	= 2'b00; // X
		end

		default: begin
			Jump	= 1'b0;
			Branch 	= 1'b0;
			Imm_Src = 3'b000;
			ALU_Src = 1'b0;
			Rd_Src 	= 2'b00;
			WE3 	= 1'b0;
			WE 	= 1'b0;
			ALU_Op 	= 2'b00;
		end
	endcase
end

endmodule
