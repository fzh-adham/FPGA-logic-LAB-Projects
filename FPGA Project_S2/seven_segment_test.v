`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    09:30:55 08/30/2025 
// Design Name: 
// Module Name:    seven_segment_test 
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
module seven_segment_test(SEG_SEL,SEG_DATA, twoLeft,twoRight,enable,clk
    );
	output [4:0] SEG_SEL;
	output [7:0] SEG_DATA;
	input [6:0] twoLeft;
	input [6:0] twoRight;
	input enable;
	input clk;
	
	wire seven_seg_clk;
	
	Clock clock2(.newClock(seven_seg_clk), .clk(clk),.cnt(100000));
	
		sevenSegment sevSeg(
		.SEG_SEL(SEG_SEL),
		.SEG_DATA(SEG_DATA),
		.twoLeft(twoLeft),
		.twoRight(twoRight),
		.enable(1'b1),
		.clk(seven_seg_clk)
		);
		
	


endmodule
