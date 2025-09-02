// Emma Angel
// eangel@hmc.edu
// 8/31/2025
// Summary: Takes in a 4 bit binary s and controls the 3 leds along with a 7 segment display
module top (
	input logic [3:0] s,
	output logic [2:0] led,
	output logic [6:0] seg
	);
	// Define internal variables
	logic clk;
	logic reset = 1;
	logic [24:0] counter = 0;
	// Internal high-speed oscillator
	HSOSC #(.CLKHF_DIV(2'b00))
	hf_osc (.CLKHFPU(1'b1), .CLKHFEN(1'b1), .CLKHF(clk));
	
    // LED0/1 combinational logic
	assign led[0] = s[0] ^ s[1]; // XOR gate
	assign led[1] = s[2] && s[3]; // AND gate
	
   // Clk divider 48MHz -> 2.4 Hz for LED[2] to blink at 2.4HZ
   always_ff @(posedge clk) begin
	if(reset == 0) begin
		counter <= 0;
		led[2] <= 0;
	end
     else if (counter == 24'd10000000) begin
		 counter <= 0;
		 led[2] <= ~led[2];
	end
	else begin
		counter <= counter + 1;
		led[2] <= led[2];
	end
  end
  
  // 7 segment module
  seven_seg dut(s,seg);
 
endmodule