`timescale 1ns / 1ps


module Test4bit;

	// Inputs
	reg [3:0] a;
	reg [3:0] b;
	reg cin;

	// Outputs
	wire cout;
	wire [3:0] sum;

	// Instantiate the Unit Under Test (UUT)
	add_substract4 uut (
		.a(a), 
		.b(b), 
		.cin(cin), 
		.cout(cout), 
		.S(sum)
	);

	initial begin
		// sum:two positive integers
		a = 4'b0011;
		b = 4'b0001;
		cin = 0;
		#100;
        
		// sum:a negative & b positive
      a = 4'b1011;
		b = 4'b0011;
		cin = 0;
		#100;
		//sum:both negatives
		a = 4'b1011;
		b = 4'b1111;
		cin = 0;
		#100;
		//substraction:both positive
		a = 4'b0011;
		b = 4'b0111;
		cin = 1;
		#100;
		//substraction:a negative & b positive
		a = 4'b1011;
		b = 4'b0011;
		cin = 1;
		#100;
		//substraction:both negatives
		a = 4'b1010;
		b = 4'b1011;
		cin = 1;
		#100;
		
		a = 4'b1100;
		b = 4'b1000;
		cin = 0;
		#100;
	end
      
endmodule

