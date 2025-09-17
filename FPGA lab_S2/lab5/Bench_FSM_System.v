`timescale 1ns / 1ps

module testFSM_System;

	// Inputs
	reg confirm;
	reg [3:0] passInput;
	reg [3:0] dataInput;
	reg Request;
	reg clk;
	reg resetRegs;

	// Outputs
	wire [3:0] oddData;
	wire [3:0] evenData;
   wire [2:0] current_state;
	// Instantiate the Unit Under Test (UUT)
	DigitalSystem_Top uut (
		.confirm(confirm), 
		.pass_data(passInput), 
		.enable(Request), 
		.clk(clk), 
		.reset(resetRegs), 
		.reg_odd(oddData), 
		.reg_even(evenData),.current_state(current_state)
	);
   initial begin
	   clk=1'b0;
		repeat(20)
		  #10 clk=~clk;
	end
	initial begin
		// Initialize Inputs
		confirm = 0;
		passInput = 4'b0000;
		dataInput = 4'b0100;
		Request = 0;
		resetRegs = 1;

		// Wait 100 ns for global reset to finish
		#30;
        
		// Add stimulus here
		resetRegs = 0;
      Request = 1;
		confirm=1;
		#40;
		Request=0;
		#20;
		Request=1;
		passInput = 4'b1101;
		confirm=1;
		#20;
		
	end
      
endmodule

