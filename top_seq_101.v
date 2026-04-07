//top-level design for sequence 101
module top_seq_101(in,clk_in,rst_n,out,state,clk_led);
	//ports
	input 			in;
	input 			clk_in;
	input 			rst_n;
	output 			out;
	output [1:0] 	state;
	output 			clk_led;
	
	//nets
	wire clk_w;
	
	
	// clock dividder instatnce

clk_div #(.PERIOD_OUT(3)) clk_div_inst(
	.clk_out(clk_w),
	.clk_led(clk_led),
	.clk_in(clk_in)
);

	//sequence 1010 instance
	seq_101 seq_101_inst(
	 .out(out), 
	 .state(state), 
	 .clk(clk_w), 
	 .rst_n(rst_n), 
	 .in(in)
	);


endmodule // end of module top_seq_101