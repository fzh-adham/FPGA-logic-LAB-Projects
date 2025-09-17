`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:18:33 06/01/2025 
// Design Name: 
// Module Name:    sevenSegment 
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
module sevenSegment(SEG_SEL,SEG_DATA, twoLeft,twoRight,enable,clk);
	output reg [4:0] SEG_SEL;
	output reg [7:0] SEG_DATA;
	input [8:0] twoLeft;
	input [6:0] twoRight;
	input enable;
	input clk;
	wire [3:0]left_left;
	wire [3:0]left_right;
	wire [3:0]right_left;
	wire [3:0]right_right;
	
	reg [1:0] counter = 0;
	
	bin2BCD b1 (.inp(twoLeft),.out1(left_left),.out0(left_right));
	bin2BCD b2 (.inp({2'b00,twoRight}),.out1(right_left),.out0(right_right));

	always @(posedge clk) begin
		if(enable == 1) begin
			case(counter)
				2'b00:begin
					SEG_SEL = 5'b00001;
					counter = 1;
					case(right_right)
					4'b0000:SEG_DATA = 8'b00111111;
					4'b0001:SEG_DATA = 8'b00000110;
					4'b0010:SEG_DATA = 8'b01011011;
					4'b0011:SEG_DATA = 8'b01001111;
					4'b0100:SEG_DATA = 8'b01100110;
					4'b0101:SEG_DATA = 8'b01101101;
					4'b0110:SEG_DATA = 8'b01111101;
					4'b0111:SEG_DATA = 8'b00000111;
					4'b1000:SEG_DATA = 8'b01111111;
					4'b1001:SEG_DATA = 8'b01101111;
					endcase
				end
				2'b01:begin
					SEG_SEL = 5'b00010;
					counter = 2;
					case(right_left)
					4'b0000:SEG_DATA = 8'b00111111;
					4'b0001:SEG_DATA = 8'b00000110;
					4'b0010:SEG_DATA = 8'b01011011;
					4'b0011:SEG_DATA = 8'b01001111;
					4'b0100:SEG_DATA = 8'b01100110;
					4'b0101:SEG_DATA = 8'b01101101;
					4'b0110:SEG_DATA = 8'b01111101;
					4'b0111:SEG_DATA = 8'b00000111;
					4'b1000:SEG_DATA = 8'b01111111;
					4'b1001:SEG_DATA = 8'b01101111;
					endcase
				end
				2'b10:begin
					SEG_SEL = 5'b00100;
					counter = 3;
					case(left_right)
					4'b0000:SEG_DATA = 8'b00111111;
					4'b0001:SEG_DATA = 8'b00000110;
					4'b0010:SEG_DATA = 8'b01011011;
					4'b0011:SEG_DATA = 8'b01001111;
					4'b0100:SEG_DATA = 8'b01100110;
					4'b0101:SEG_DATA = 8'b01101101;
					4'b0110:SEG_DATA = 8'b01111101;
					4'b0111:SEG_DATA = 8'b00000111;
					4'b1000:SEG_DATA = 8'b01111111;
					4'b1001:SEG_DATA = 8'b01101111;
					endcase
				end
				2'b11:begin
					SEG_SEL = 5'b01000;
					counter = 0;
					case(left_left)
					4'b0000:SEG_DATA = 8'b00111111;
					4'b0001:SEG_DATA = 8'b00000110;
					4'b0010:SEG_DATA = 8'b01011011;
					4'b0011:SEG_DATA = 8'b01001111;
					4'b0100:SEG_DATA = 8'b01100110;
					4'b0101:SEG_DATA = 8'b01101101;
					4'b0110:SEG_DATA = 8'b01111101;
					4'b0111:SEG_DATA = 8'b00000111;
					4'b1000:SEG_DATA = 8'b01111111;
					4'b1001:SEG_DATA = 8'b01101111;
					endcase
				end
			
			endcase
		end
		else begin
			SEG_DATA = 0;
		end
	end

endmodule
