`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:18:52 08/30/2025 
// Design Name: 
// Module Name:    debouncer 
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
module debouncer(clk,inp,outp
    );
	 
	 input clk;
	 input inp;
	 output reg outp;
	 
	 reg [40:0]count = 0;
	 
	 always @(posedge clk) begin
		if(inp == 0) begin
			count = count +1;
			if(count >= 4000000) begin
				outp = 0;
			end
			else 
				outp = 1;
		end
		else begin
		 count = 0;
		 outp = 1;
		end
	 
	 end
	 
	 
	 
	 


endmodule
