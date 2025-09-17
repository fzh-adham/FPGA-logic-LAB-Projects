`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   15:04:58 09/01/2025
// Design Name:   calcT
// Module Name:   C:/Users/hos/Desktop/Project/calcT_tb.v
// Project Name:  Project
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: calcT
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module calcT_tb;

	// Inputs
	reg [2:0] w;
	reg [1:0] c;
	reg [1:0] a;
	reg g;

	// Outputs
	wire [8:0] T;

	// Instantiate the Unit Under Test (UUT)
	calcT uut (
		.w(w), 
		.c(c), 
		.a(a), 
		.g(g), 
		.T(T)
	);
	
			integer i;
		integer j;

	initial begin
		// Initialize Inputs
		w = 0;
		c = 0;
		a = 0;
		g = 0;

		// Wait 100 ns for global reset to finish
		#100;
		
		for(i=0;i<8;i =i +1) begin
			for(j = 0; j< 4; j = j+1) begin
				c = j;
				w = i;
				#100;
			end
		end
        
		// Add stimulus here

	end
      
endmodule

