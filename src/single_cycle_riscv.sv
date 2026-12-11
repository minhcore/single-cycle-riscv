module single_cycle_riscv (
	input logic	clk,
	input logic	rst_n,

	output logic [5:0] dummy_output // pnr
);

logic [31:0] PC_Out, PC_In, PC_Plus_Imm, PC_Plus_4, Instr, WD3, RD1, RD2, Ex_Out, B, ALU_Result, Ram_Output;
logic WE3, ALU_Control, zero, ALU_Src, WE, Branch, Jump, PC_Src;
logic [1:0] ALU_Op, Rd_Src;
logic [2:0] Imm_Src;

// dummy assign
assign dummy_output = {^PC_Out, ^Instr, ^ALU_Result, ^RD1, ^RD2, ^Ram_Output};

// =================== Program Counter (PC) ================ //
assign PC_Plus_Imm = PC_Out + Ex_Out;
assign PC_Plus_4 = PC_Out + 32'd4;
assign PC_In = (PC_Src) ? PC_Plus_Imm : PC_Plus_4;
program_counter #() PC (
	.clk	(clk),
	.rst_n	(rst_n),
	.PC_In  (PC_In),
	.PC_Out	(PC_Out)	
);

// =================== Instruction Memory (ROM)  ================ //
instruction_memory #() ROM (
	.A	(PC_Out),
	.Instr	(Instr)
);

// =================== Register File ================ //
assign WD3 = (Rd_Src == 2'b00) ? ALU_Result : (Rd_Src == 2'b01) ? Ram_Output : PC_Plus_4;
register_file register(
	.clk	(clk),
	.rst_n	(rst_n),
	.A1	(Instr[19:15]),
	.A2	(Instr[24:20]),
	.A3	(Instr[11:7]),
	.WD3	(WD3),
	.WE3	(WE3),
	.RD1	(RD1),
	.RD2	(RD2)
);

// =================== Immediate Extend ================ //
extend imm_ext (
	.Ex_In	(Instr),
	.Imm_Src(Imm_Src),
	.Ex_Out	(Ex_Out)
);

// =================== ALU ================ //
assign B = (ALU_Src) ? Ex_Out : RD2;
alu ALU (
	.A		(RD1),
	.B		(B),
	.ALU_Control	(ALU_Control),
	.ALU_Result	(ALU_Result),
	.zero		(zero)
);

// =================== Data Memory (RAM) ================ //
data_memory #() RAM (
	.clk	(clk),
	.rst_n	(rst_n),
	.A	(ALU_Result),
	.WD	(RD2),
	.WE	(WE),
	.RD	(Ram_Output)
);

// =================== Main Decoder ================ //
assign PC_Src = (zero & Branch) | Jump;
main_decoder main_decoder (
	.Op	(Instr[6:0]),
	.Jump	(Jump),
	.Branch	(Branch),
	.Imm_Src(Imm_Src),
	.ALU_Src(ALU_Src),
	.Rd_Src	(Rd_Src),
	.WE3	(WE3),
	.WE	(WE),
	.ALU_Op	(ALU_Op)
);

// =================== ALU Decoder ================ //
alu_decoder alu_decoder (
	.ALU_Op		(ALU_Op),
	.funct3		(Instr[14:12]),
	.funct7		(Instr[31:25]),
	.ALU_Control	(ALU_Control)
);

endmodule
