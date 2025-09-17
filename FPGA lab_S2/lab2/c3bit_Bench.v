`timescale 1ns / 1ps


module c3bitTest;
   reg [2:0]A;
	reg[2:0] B;
	reg L,E,G;

	// Outputs
	wire LT,EQ,Gt;

	// Instantiate the Unit Under Test (UUT)
	comparator3bit uut (
		.A(A),.B(B),.LI(L),.GI(G),.EI(E),.LO(LT),.GO(Gt),.EO(EQ)
	);

	initial begin
		// Initialize Inputs
      L=1;
		G=0;
		E=0;
		A=3'b100;
		B=3'b011;
		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
		L=0;
      G=1;
		E=0;
		A=3'b000;
		B=3'b011;
		#100;
		
		G=0;
		E=1;
		L=0;
		A=3'b000;
		B=3'b011;
		#100;
		
	
		A=3'b011;
		B=3'b011;
		#100;
		$finish;
	end
      
endmodule

