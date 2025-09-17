`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   13:11:49 04/29/2025
// Design Name:   adder_substracter
// Module Name:   C:/.Xilinx/lab7/Test2bit.v
// Project Name:  lab7
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: adder_substracter
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module Test2bit;

	// Inputs
	reg a;
	reg b;
	reg sel;
	reg cin;

	// Outputs
	wire cout;
	wire sum;

	// Instantiate the Unit Under Test (UUT)
	adder_substracter2 uut (
		.a(a), 
		.b(b), 
		.sel(sel), 
		.cin(cin), 
		.cout(cout), 
		.sum(sum)
	);

	initial begin
		// Initialize Inputs
		a = 0;
		b = 0;
		sel = 0;
		cin = 0;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
      a=1;
		b=0;
		sel=0;
		cin=0;
		#100;
		
		a=1;
		b=1;
		sel=0;
		cin=0;
		#100;
		
		a=0;
		b=1;
		sel=1;
		cin=1;
		#100;
	end
      
endmodule

