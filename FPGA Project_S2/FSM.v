`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:59:12 06/01/2025 
// Design Name: 
// Module Name:    FSM 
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


module FSM(buzzer, state, time_remaining, exc_num, clk, start, reset, skip, inp_time,exc_main);

	parameter READING = 0;
	parameter EXERCISE = 1;
	parameter REST = 2;
	parameter FINISH = 3;
	parameter EXC_TIME = 45;
	parameter REST_TIME = 15;


	input clk, start, reset, skip;
	input [8:0] inp_time;

	output buzzer;
	output [1:0] state;
	output [6:0] time_remaining;
	output [8:0] exc_num;
	output reg [8:0] exc_main;

	reg buzzer=0;
	reg [1:0] state = READING;
	reg [6:0] time_remaining = 0;
	reg [8:0] exc_num;
	reg skipped = 0;
	
	reg [30:0] count = 0;
	reg [30:0] buz_cnt = 0;
	
	reg [30:0] skip2 = 0;




	always @(posedge clk) begin
	
		if(exc_num==0)begin
			if (state == REST) begin
				state = FINISH;
				buz_cnt = 1;
			end
			if(state == EXERCISE) begin
				state = FINISH;
				buz_cnt = 1;
			end
		end
		case ({skip,reset,start})
			3'b110: begin
				if(state == READING) begin
					state = REST;
					time_remaining = REST_TIME;
					exc_num = inp_time;
					count = 0;
					exc_main = inp_time;
				end
			end
			3'b101: begin
				state = READING;
				exc_num=inp_time;
				time_remaining = 0;
				count = 0;
			end
			3'b011: begin
				if(skipped == 0) begin
					skip2 = 0;
					if(state == EXERCISE) begin
						if(exc_num==0) 
							exc_num = exc_num +1;
						exc_num = exc_num-1;
						time_remaining = EXC_TIME;
						skipped = 1;
						count = 0;
					end
					if(state == REST) begin
						state = EXERCISE;
						time_remaining = EXC_TIME;
						skipped = 1;
						count = 0;
					end
				end

			end
		endcase
		
		if(skip == 1) begin
			skip2 = skip2 +1;
			if(skip2 >= 1000000)
				skipped = 0;
		end
	
	
		if(buzzer ==1) begin
		buz_cnt = buz_cnt +1;
		if(buz_cnt == 30000000) begin
		buzzer = 0;
		buz_cnt = 0;
		end
		end
		
		case(state)
			EXERCISE: begin
				if(exc_num == 0) begin
					state = FINISH;
					count = 0;
					buz_cnt = 1;
					buzzer=1;
				end
				else if(time_remaining == 0)begin
					if(exc_num != 1)begin
						buzzer = 1;
						state = REST;
					end
					else begin
						state = FINISH;
						buz_cnt = 1;
						buzzer=1;
					end
					exc_num = exc_num -1;
					time_remaining = REST_TIME;
					count = 0;
				end
				else begin
					count = count +1;
					if(count== 40000000) begin
						time_remaining = time_remaining -1;
						count = 0;
					end
				end
			end

			FINISH: begin
				buzzer = 1;
				if(buz_cnt == 0) begin
					state = READING;
					count = 0;
				end
				
				
			end

			REST: begin
				if(exc_num == 0) begin
					state = FINISH;
					buz_cnt = 1;
				end		
				else if(time_remaining == 0)begin
					state = EXERCISE;
					buzzer = 1;
					time_remaining = EXC_TIME;
				end		
				else begin
					count = count +1;
					if(count == 40000000) begin
						time_remaining = time_remaining -1;
						count = 0;
					end
				end
			end
			
			READING: begin
				time_remaining = 0;
				exc_num = inp_time;
			end

		endcase
	end


endmodule
