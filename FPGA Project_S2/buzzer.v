`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:35:44 06/01/2025 
// Design Name: 
// Module Name:    buzzer 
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
module buzzer(buz ,clk,count,enable,total);
	input clk;
	input [20:0] count;
	input enable;
	input [40:0] total;
	reg [20:0]cnt = 0;
	reg [40:0] tot = 0;
	output buz;
	reg buz = 0;
	
	always @(posedge clk)begin
		//   && total > tot
		if(enable) begin
			cnt = cnt +1;
			if(cnt == count) begin
				cnt = 0;
				buz = ~buz;
			end
		end
		else begin
			buz = 0;
		end
	end


endmodule
