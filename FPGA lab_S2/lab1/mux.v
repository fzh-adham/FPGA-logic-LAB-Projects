`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   17:17:54 04/16/2025
// Design Name:   mux_4to1
// Module Name:   C:/.Xilinx/lab5/mux.v
// Project Name:  lab5
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: mux_4to1
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module mux;

	// Inputs
	reg C1;
	reg C0;
	reg X0;
	reg X1;
	reg X2;
	reg X3;

	// Outputs
	wire M;

	// Instantiate the Unit Under Test (UUT)
	mux_4to1 uut (
		.C1(C1), 
		.C0(C0), 
		.X0(X0), 
		.X1(X1), 
		.X2(X2), 
		.X3(X3), 
		.M(M)
	);

	initial begin
		// Initialize Inputs
		C1 = 1;
		C0 = 0;
		X0 = 0;
		X1 = 0;
		X2 = 1;
		X3 = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
      C1 = 0;
		C0 = 0;
		X0 = 0;
		X1 = 1;
		X2 = 1;
		X3 = 1;

		// Wait 100 ns for global reset to finish
		#100;
		C1 = 0;
		C0 = 1;
		X0 = 0;
		X1 = 1;
		X2 = 0;
		X3 = 0;

		// Wait 100 ns for global reset to finish
		#100;
		C1 = 1;
		C0 = 1;
		X0 = 1;
		X1 = 1;
		X2 = 1;
		X3 = 0;

		// Wait 100 ns for global reset to finish
		#100;
	end
      
endmodule

