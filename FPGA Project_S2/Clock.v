`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:21:06 06/01/2025 
// Design Name: 
// Module Name:    Clock 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module Clock(newClock ,clk,cnt);
	input clk;
	output newClock;
	reg newClock = 0;
	input [30:0] cnt;
	
	reg [30:0]counter = 0;
	
	

	always @(posedge clk) begin
		counter = counter +1;
		if(counter == cnt) begin
			newClock = ~newClock;
			counter = 0;
		end
	end

endmodule
