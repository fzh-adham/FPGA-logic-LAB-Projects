`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   15:16:00 08/31/2025
// Design Name:   LCD
// Module Name:   C:/Users/hos/Desktop/Project/lcd_tb.v
// Project Name:  Project
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: LCD
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module lcd_tb;

	// Inputs
	reg clk;
	reg [1:0] state;
	reg [8:0] exc_num;
	reg [6:0] time_remaining;

	// Outputs
	wire rs;
	wire rw;
	wire [7:0] data;
	wire en;

	// Instantiate the Unit Under Test (UUT)
	LCD uut (
		.rs(rs), 
		.rw(rw), 
		.clk(clk), 
		.data(data), 
		.en(en), 
		.state(state), 
		.exc_num(exc_num), 
		.time_remaining(time_remaining)
	);

	initial begin
		// Initialize Inputs
		clk = 0;
		state = 1;
		exc_num = 8;
		time_remaining = 45;

		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here

	end
	
		initial begin
		clk = 0;
		forever begin
			#2;
			clk = ~clk;
		end
	end
      
endmodule

