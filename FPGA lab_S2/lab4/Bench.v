`timescale 1ns / 1ps

module Test2;

	// Inputs
	reg UD;
	reg clk;
	reg reset;

	// Outputs
	wire [4:0] SEG_SEL;
   wire [7:0]SEG_DATA;

	// Instantiate the Unit Under Test (UUT)
   counter counter( UD,reset, clk, SEG_SEL,
  SEG_DATA);
  
      initial begin
		
      clk=0;
		repeat(18)
	    #10 clk=~clk;
	end
	initial begin
	   UD =1'b0;
		reset=1;
		#20;
		reset=0;
		#10;
      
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

       

