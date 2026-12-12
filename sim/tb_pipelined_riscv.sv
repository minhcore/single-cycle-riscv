module tb_pipelined_riscv ();
	localparam PERIOD = 20;	

	logic clk, rst_n; 
	logic [5:0] dummy_output;

	pipelined_riscv DUT(
		.clk(clk),
		.rst_n(rst_n),
		.dummy_output(dummy_output)
	);

	always #(PERIOD/2) clk = ~clk;

	initial begin
		clk = 1;
		rst_n = 1;
		#16 rst_n = 0;
		repeat (3) @(posedge clk);
		#3 rst_n = 1;
		
		#(30 * PERIOD);

		$finish;
	end

	initial begin
		$dumpfile("build/wave.vcd");
		$dumpvars(0, tb_pipelined_riscv);	
	end
endmodule
