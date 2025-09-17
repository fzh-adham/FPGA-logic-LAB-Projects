`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    08:29:22 08/31/2025 
// Design Name: 
// Module Name:    LCD 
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




module LCD(rs,rw,clk,data,en, state,exc_num,time_remaining
    );
	 
	
	 
	 
	 input clk;
	 output reg [7:0]data;
	 output reg en = 1;
	 output reg rs = 0;
	 output reg rw = 0;
	 input [1:0] state;
	 input [8:0] exc_num;
	 input [6:0] time_remaining;
	
	 
	 reg [3:0] curr_char = 0;
	 reg curr_line = 0;
	 
	 wire [3:0] tim1;
	 wire [3:0] tim0;
	 
	 wire [3:0] exc_tens;
	 wire [3:0] exc_ones;
	 
	 bin2BCD c1 (.inp(time_remaining),.out1(tim1),.out0(tim0));
	 bin2BCD c2 (.inp(exc_num),.out1(exc_tens),.out0(exc_ones));
	 
	 reg [7:0] curr_text [0:15];
	 
	 reg [127:0] reading          ="READING...      ";

	 
	 reg [127:0] time_rem         ="TIME: 00S       ";
	 reg [127:0] empty            ="----------------";
	 
	 reg [127:0] lungs_right      ="LUNGS-RIGHT     ";
	 reg [127:0] lungs_left       ="LUNGS-LEFT      ";
	 reg [127:0] push_ups         ="PUSH-UPS        ";
	 reg [127:0] ticep_dips       ="TRICEP-DIPS     ";
	 reg [127:0] squat_jumps      ="SQUAT-JUMPS     ";
	 
	 reg [127:0] mountain_climbers="MOUNTAIN-CLIMBER";
	 reg [127:0] plank_ladder     ="PLANK-LADDER    ";
	 reg [127:0] wall_sit_hold    ="WALL-SIT_HOLD   ";
	 reg [127:0] plank_hold       ="PLANK-HOLD      ";
	 reg [127:0] burpees          ="BURPEES         ";
	
	
	task copy_arr;
		input [127:0] src;
		integer j;
		begin
			for(j=0;j<16;j = j+1)
				curr_text[j]=src[8*(16-j)-1 -:8];
		end
	endtask
	 
	 reg [2:0] st=0;
	reg [2:0] cnt = 0;
	
	reg start = 0;
	 
	 
	 
	 
	 always @(posedge clk) begin


		if(start==0) begin
			start = 1;
			st = 0;
			cnt = 0;
		end

		if(state==0) begin
			if(curr_line==0)
				copy_arr(reading);
			if(curr_line==1)
				copy_arr(empty);
		end
		else begin
			time_rem[79-:8] = tim1 + "0";
			time_rem[71-:8] = tim0 + "0";
			if(curr_line==1)
				copy_arr(time_rem);
			else begin
			case(exc_ones)
				0:begin
					copy_arr(lungs_right);
				end
				1:begin
					copy_arr(lungs_left);
				end
				2:begin
					copy_arr(push_ups);
				end
				3:begin
					copy_arr(squat_jumps);
				end
				4:begin
					copy_arr(ticep_dips);
				end
				
				5:begin
					copy_arr(mountain_climbers);
				end
				6:begin
					copy_arr(plank_ladder);
				end
				7:begin
					copy_arr(wall_sit_hold);
				end
				8:begin
					copy_arr(plank_hold);
				end
				9:begin
					copy_arr(burpees);
				end
			endcase
			end
		end

		case(st)
			0: begin
				rs = 0;
				rw = 0;
				case(cnt)
					0: begin

						cnt = cnt+1;
						st = 1;
						data = 8'h38;
						en = 1;
					end
					1: begin
						cnt = cnt+1;
						st = 1;
						data = 8'h0C;
						en = 1;
					end
					2: begin
						cnt = cnt+1;
						st = 1;
						en = 1;
						data = 8'h01;
					end
					3: begin
						cnt = cnt+1;
						en = 1;
						st = 1;
						data = 8'h06;
					end
					4: begin
						st = 2;
						en = 1;
					end
					default:begin
						cnt = 0;
					end
				endcase
			end
			1: begin
				en = 0;
				st = 0;
			end
			2: begin
				rs = 0;
				data = curr_line*64 + 128 + curr_char;
				st = 3;
				en = 1;
			end
			3: begin
				en = 0;
				st = 4;
			end
			4: begin
				en = 1;
				st = 5;
				data = curr_text[curr_char];
				rs = 1;
				if(curr_char==15) begin
					curr_char = 0;
					curr_line = ~curr_line;
				end
				else begin
					curr_char = curr_char+1;
				end
			end
			5: begin
				en =0;
				st = 2;
			end
			default: begin
				st = 0;
				cnt = 0;
			end
		endcase

		
	 end
	 
	 


endmodule

