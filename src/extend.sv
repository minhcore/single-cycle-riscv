module extend (
	input logic [31:0]		Ex_In,
	input logic [1:0]		Imm_Src,

	output logic [31:0]		Ex_Out
);

localparam logic [1:0] R_TYPE = 2'b00;
localparam logic [1:0] I_TYPE = 2'b01;
localparam logic [1:0] S_TYPE = 2'b10;
localparam logic [1:0] B_TYPE = 2'b11;

always_comb begin
	case(Imm_Src) 
		R_TYPE: Ex_Out = 32'd0;
		I_TYPE: Ex_Out = {{21{Ex_In[31]}}, Ex_In[30:20]};
		S_TYPE: Ex_Out = {{21{Ex_In[31]}}, Ex_In[30:25], Ex_In[11:7]};
		B_TYPE: Ex_Out = {{20{Ex_In[31]}}, Ex_In[7], Ex_In[30:25], Ex_In[11:8], 1'b0};
		default: Ex_Out = 32'd0;
	endcase
end

endmodule
