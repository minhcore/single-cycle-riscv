module extend (
	input logic [31:0]		Ex_In,
	input logic [2:0]		Imm_Src,

	output logic [31:0]		Ex_Out
);

localparam logic [2:0] R_TYPE = 3'b000;
localparam logic [2:0] I_TYPE = 3'b001;
localparam logic [2:0] S_TYPE = 3'b010;
localparam logic [2:0] B_TYPE = 3'b011;
localparam logic [2:0] J_TYPE = 3'b100;

always_comb begin
	case(Imm_Src) 
		R_TYPE: Ex_Out = 32'd0;
		I_TYPE: Ex_Out = {{21{Ex_In[31]}}, Ex_In[30:20]};
		S_TYPE: Ex_Out = {{21{Ex_In[31]}}, Ex_In[30:25], Ex_In[11:7]};
		B_TYPE: Ex_Out = {{20{Ex_In[31]}}, Ex_In[7], Ex_In[30:25], Ex_In[11:8], 1'b0};
		J_TYPE: Ex_Out = {{11{Ex_In[31]}}, Ex_In[19:12], Ex_In[20], Ex_In[30:21], 1'b0};
		default: Ex_Out = 32'd0;
	endcase
end

endmodule
