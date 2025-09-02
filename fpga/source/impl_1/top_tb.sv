// Emma Angel
// eangel@hmc.edu
// 8/31/2025
// Summary: Testbench for top module, checks s input to LED outputs
`timescale 1ns/1ps
module top_testbench();
	logic reset;
	logic clk;
	// inputs, outputs, and expected outputs
	logic [3:0] s;
	logic [2:0] led;
	logic [2:0] led_expected;
	logic [6:0] seg;
	logic [6:0] seg_expected;
	logic [31:0] vectornum, errors;
	logic [14:0] testvectors[10000:0];
	
	// Instantiation of top module
	top dut(
	.s(s),
	.led(led),
	.seg(seg)
	);
	
	
	// Generate clock.
	always begin
		clk=1; #5;
		clk=0; #5;
	end
		
	initial begin
			$readmemb("./top.tv", testvectors); // Read in test vectors
			vectornum=0;
			errors=0;
			reset=0; #22;
			reset=1;
	end
		
	// Apply test vectors on rising edge of clk.
	always @(posedge clk) begin
		#1;
		{s, led_expected, seg_expected } = testvectors[vectornum];
		end
		
	// Check results on falling edge of clk.
	always @(negedge clk)
		if (reset) begin // active low reset
			if (led !== led_expected || seg !== seg_expected) begin
				$display("Error: inputs = %b", {led, seg});
				$display(" outputs = %b %b (%b %b expected)", led, seg, led_expected, seg_expected);
				// Increment the count of errors.
				errors = errors + 1;
			end
		vectornum = vectornum + 1;
		// Reached end of test vectors
		if (testvectors[vectornum] === 14'bx) begin
			$display("%d tests completed with %d errors", vectornum, errors);
			// Stop the simulation
			$stop;
		end
	end
endmodule
