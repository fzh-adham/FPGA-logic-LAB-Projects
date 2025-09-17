`timescale 1ns / 1ps


module c8bitTest;

	// Inputs
	reg [7:0] A;
	reg [7:0] B;
	reg LI;
	reg EI;
	reg GI;

	// Outputs
	wire LO;
	wire EO;
	wire GO;

	// Instantiate the Unit Under Test (UUT)
	comparator8bit uut (
		.A(A), 
		.B(B), 
		.L(LI), 
		.E(EI), 
		.G(GI), 
		.LT(LO), 
		.EQ(EO), 
		.Gt(GO)
	);

	initial begin
		// Initialize Inputs
		A = 8'b00000000;
		B = 8'b00000001;
		LI = 0;
		EI = 0;
		GI = 1;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
      A = 8'b10000000;
		B = 8'b00000001;
		LI = 1;
		EI = 0;
		GI = 0;
		#100;
		A = 8'b10000000;
		B = 8'b00000001;
		LI = 0;
		EI = 1;
		GI = 0;
		#100;
		A = 8'b10000001;
		B = 8'b10000001;
		LI = 0;
		EI = 1;
		GI = 0;
		#100;
	end
      
endmodule

