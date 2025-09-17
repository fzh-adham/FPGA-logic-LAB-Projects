`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   16:50:52 04/16/2025
// Design Name:   lab5
// Module Name:   C:/.Xilinx/lab5/t1.v
// Project Name:  lab5
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: lab5
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module decoder_t;

	// Outputs
	reg [1:0] I;
	reg EN;
	wire [3:0] o;

	// Instantiate the Unit Under Test (UUT)
	decoder_2to4  uut (
		I,EN,o
	);

	initial begin
		// Initialize Inputs
		EN=1;
      I=2'b00;
		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
      I=2'b01;
		#100;
		I=2'b10;
		#100;
		EN=0;
		I=2'b11;
		#100;
		EN=1;
		I=2'b11;
	end
      
endmodule

