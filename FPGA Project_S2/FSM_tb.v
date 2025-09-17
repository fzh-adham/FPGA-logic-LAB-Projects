`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:59:41 06/01/2025 
// Design Name: 
// Module Name:    FSM_tb 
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
module FSM_tb;


	wire buzzer;
	wire [1:0] state;
	wire [5:0] time_remaining;
	wire [7:0] exc_num;
	reg clk;
	reg start;
	reg reset;
	reg skip;
	reg [7:0] inp_time;

	FSM fs(.buzzer(buzzer), .state(state), .time_remaining(time_remaining), .exc_num(exc_num), .clk(clk), .start(start), .reset(reset), .skip(skip), .inp_time(inp_time));


	initial begin
		inp_time = 8'b00000001;
		start = 0;
		skip = 0;
		reset = 0;		start = 0;
		skip = 0;
		reset = 0;
		#50;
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


	initial begin
		clk = 0;
		forever begin
			#2;
			clk = ~clk;
		end
	end

	//initial begin
	//	$timeformat(-9, 1, " ns", 8);
	//	$monitor("time=%t clk=%b state=%b start=%d skip=%d reset=%d exc_num=%d time_remaining=%d buzzer=%d", $time,
	//	 clk, state, start, skip, reset, exc_num, time_remaining, buzzer);
	//	$dumpfile("FSM_tb.vcd");
	//	$dumpvars(0, FSM_tb);
	//end	



endmodule