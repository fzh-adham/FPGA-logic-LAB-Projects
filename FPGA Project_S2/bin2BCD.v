`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    09:15:39 08/31/2025 
// Design Name: 
// Module Name:    bin2BCD 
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
module bin2BCD(inp,out1,out0
    );
	 input [8:0] inp;
	 output reg [3:0] out1;
	 output reg [3:0] out0;
	 reg [8:0]inp2;
	 
	 always @(inp) begin
		inp2 = inp;
		if(inp2 >= 200)
			inp2 = inp2 -200;
		if(inp2 >= 100) 
			inp2 = inp2-100;
		if(inp2 >= 90) begin
			out1 = 9;
			out0 = inp2 -90;
		end
		else if(inp2>= 80) begin
			out1 = 8;
			out0 = inp2 -80;
		end
		else if(inp2>= 70) begin
			out1 = 7;
			out0 = inp2 -70;
		end
		else if(inp2 >= 60) begin
			out1 = 6;
			out0 = inp2 -60;
		end
		else if(inp2 >= 50) begin
			out1 = 5;
			out0 = inp2 -50;
		end
		else if(inp2 >= 40) begin
			out1 = 4;
			out0 = inp2 -40;
		end
		else if(inp2 >= 30) begin
			out1 = 3;
			out0 = inp2 -30;
		end
		else if(inp2 >= 20) begin
			out1 = 2;
			out0 = inp2 -20;
		end
		else if(inp2 >= 10) begin
			out1 = 1;
			out0 = inp2 -10;
		end
		else if(inp2 >= 0) begin
			out1 = 0;
			out0 = inp2;
		end
		
	 end


endmodule
