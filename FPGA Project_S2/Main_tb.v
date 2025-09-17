`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   21:35:38 06/01/2025
// Design Name:   Main
// Module Name:   C:/Users/hosein/Desktop/New folder/Project/Main_tb.v
// Project Name:  Project
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: Main
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module Main_tb;

	// Inputs
	reg start;
	reg reset;
	reg skip;
	reg [7:0] inp_time;

	// Outputs
	wire buz;
	wire [4:0] SEG_SEL;
	wire [7:0] SEG_DATA;
	wire newClock;
	wire [1:0] state;
	wire [5:0] time_remaining;
	wire [7:0] exc_num;

	// Instantiate the Unit Under Test (UUT)
	Main uut (
		.buz(buz), 
		.SEG_SEL(SEG_SEL), 
		.SEG_DATA(SEG_DATA), 
		.start(start), 
		.reset(reset), 
		.skip(skip), 
		.inp_time(inp_time),
		.newClock(newClock),
		.exc_num(exc_num),
		.time_remaining(time_remaining),
		.state(state)
	);
	
	
	initial begin
		inp_time = 8'b00000001;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 1;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 1;
		#50;
		start = 1;
		skip = 0;
		reset = 0;
		#50;
		start = 1;
		skip = 0;
		reset = 0;
		#50;
		start = 1;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 1;
		#50;
		start = 0;
		skip = 1;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 1;
		#50;
		inp_time = 8'b00000001;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 1;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 1;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 0;
		skip = 0;
		reset = 0;
		#50;
		start = 1;
		skip = 0;
		reset = 0;
		#50;		
		
		#500;
		$finish;
	end


      
endmodule

