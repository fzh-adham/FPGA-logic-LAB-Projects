`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   17:03:16 04/16/2025
// Design Name:   lab5
// Module Name:   C:/.Xilinx/lab5/p_encoder.v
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

module p_encoder;
   reg I0,I1,I2,I3;
	// Outputs
	wire o0,o1,v;

	// Instantiate the Unit Under Test (UUT)
	encoder uut (
		I0,I1,I2,I3,o0,o1,v
	);

	initial begin
		// Initialize Inputs
      I0=0;I1=0;I2=0;I3=0;
		#100;
        
		// Add stimulus here
       I0=1;I1=0;I2=0;I3=0;
		#100;
		I0=1;I1=1;I2=0;I3=0;
		#100;
		I0=0;I1=1;I2=1;I3=0;
		#100;
		I0=1;I1=1;I2=1;I3=1;
		#100;
		I0=1;I1=0;I2=0;I3=1;
		#100;
	end
      
endmodule

