`timescale 1ns / 1ps

module Test;
   reg UD;
	reg clk,reset;
	// Outputs
	wire [2:0] Q;
   wire R,S;
	// Instantiate the Unit Under Test (UUT)
	circuit uut (.clk(clk),.Q(Q),.UD(UD),.R(R),.S(S),.reset(reset)
	);
	initial begin
		
      clk=0;
		repeat(18)
	    #40 clk=~clk;
	end
	initial begin
	   UD =1'b0;
		reset=1;
		#80;
		reset=0;
		#40;
      
		UD =1'b1;
		#160;
		
      UD =1'b0;
		#80;
		
		UD =1'b1;
		#80;
		
		UD =1'b0;
		#160;
		
		UD =1'b1;
		#120;
	end
endmodule
