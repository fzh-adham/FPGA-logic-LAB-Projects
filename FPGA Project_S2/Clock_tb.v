`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   20:24:32 06/01/2025
// Design Name:   Clock
// Module Name:   C:/Users/hosein/Desktop/New folder/Project/Clock_tb.v
// Project Name:  Project
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: Clock
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module Clock_tb;

	// Inputs
	reg clk;

	// Outputs
	wire newClock;

	// Instantiate the Unit Under Test (UUT)
	Clock uut (
		.newClock(newClock), 
		.clk(clk)
	);

	initial begin
		clk = 0;
		forever begin
			#1;
			clk = ~clk;
		end

	end
      
endmodule

