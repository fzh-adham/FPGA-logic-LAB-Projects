`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:38:53 06/01/2025 
// Design Name: 
// Module Name:    Main 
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
module Main(buz, SEG_SEL, SEG_DATA, start, reset, skip, clk,rest,  W,Cal,Met,G, lcd_e, lcd_rw,lcd_rs, lcd_data, exc_toggle);
	
	// also 7-segment
	
	parameter READING = 0;
	parameter EXERCISE = 1;
	parameter REST = 2;
	parameter FINISH = 3;
	
	output [4:0] SEG_SEL;
	output [7:0] SEG_DATA;
	wire [8:0] inp_time;
	input start, reset, skip;
	output reg rest;
	input [2:0]W;
	input [1:0]Cal;
	input [1:0]Met;
	input G;
	
	output lcd_e,lcd_rw,lcd_rs;
	output [7:0]lcd_data;
	
	input exc_toggle;
	
	output buz;
	wire buz;
	
	wire buzzer;
	wire [1:0] state;
	wire [6:0] time_remaining;
	wire [8:0] exc_num;
	wire lcd_clk;
	input clk;
	reg freq = 3;
	reg seg_enable = 1;
	wire seven_seg_clk;

	wire skip_db;
	
	wire [8:0] exc_main;
	
	wire [8:0]exc_out;
	
	assign exc_out = (state==READING | exc_toggle)?exc_num:(state==FINISH?exc_main:(exc_main-exc_num+1));


	Clock clock1(.newClock(lcd_clk), .clk(clk),.cnt(70000));
	Clock clock2(.newClock(seven_seg_clk), .clk(clk),.cnt(100000));
	
	debouncer db1(.clk(clk),.inp(skip),.outp(skip_db));
	
	LCD lcd(.rs(lcd_rs),.rw(lcd_rw),.clk(lcd_clk),.data(lcd_data),.en(lcd_e),.state(state),.exc_num(exc_num),.time_remaining(time_remaining));
	
	calcT cl1(.w(W),.c(Cal),.a(Met),.g(G),.T(inp_time));
	
	FSM fs(
		.buzzer(buzzer),
		.state(state), 
		.time_remaining(time_remaining), 
		.exc_num(exc_num), 
		.clk(clk), 
		.start(start), 
		.reset(reset), 
		.skip(skip_db), 
		.inp_time(inp_time),
		.exc_main(exc_main)
		);
		
	sevenSegment sevSeg(
		.SEG_SEL(SEG_SEL),
		.SEG_DATA(SEG_DATA),
		.twoLeft(exc_out),
		.twoRight(time_remaining),
		.enable(seg_enable),
		.clk(seven_seg_clk)
		);
		
	buzzer bz(
		.buz(buz), 
		.clk(clk), 
		.count(freq), 
		.enable(buzzer), 
		.total(10000000)
		);
		
		always @(state) begin
			if(state==REST) begin
				rest = 1;
			end
			else begin
			rest = 0;
			end
			if(state==FINISH)begin
				freq = 1000;
			end 
			else
				freq = 5000;
		end




endmodule
