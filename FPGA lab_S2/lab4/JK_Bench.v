`timescale 1ns / 1ps

module Test;
   reg UD;
	reg clk;
	// Outputs
	wire Q2;

	// Instantiate the Unit Under Test (UUT)
	circuit uut (.clk(clk),.Q2(Q2),.UD(UD)
	);

	initial begin
		
      clk=0;
		forever #10 clk=~clk;
	end
	initial begin
		UD =1'b0;
		#30;
      
		UD =1'b1;
		#40;
		
		UD =1'b0;
		#20;
		
		UD =1'b1;
		#20;
		
		UD =1'b0;
		#40;
		
		UD =1'b1;
		#30;
	end
endmodule

