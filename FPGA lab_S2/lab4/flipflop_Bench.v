`timescale 1ns / 1ps

module flipflopTest;

	// Inputs
	reg J;
	reg clk,K;

	// Outputs
	wire Q,Qnot;
		// Instantiate the Unit Under Test (UUT)
	JKflipflop uut (
		.clk(clk),.J(J),.K(K),.Q(Q),.Qnot(Qnot)
	);
   initial begin
	  clk=0;
	  forever #10 clk=~clk;
	  end
	initial begin
		J=0;
      K=0;
		#30;
		J=0;
      K=1;
		#30;
		J=1;
      K=0;
		#30;
		J=1;
      K=1;
		#30;
	end
      
endmodule

