`timescale 1ns / 1ps

module Main(
    input   CLK_40MHZ, 
    input  RST,      
    input START,    
    input  SKIP,     
    input [2:0] W,        
    input [1:0] CAL,      
    input  [1:0] MET,       
    input   G,       
    output [3:0] SEG_SEL,  
    output [7:0] SEG_DATA,   
    output  BUZ        
);

    
    wire clk_1hz;      
    wire clk_500hz;     

    wire [8:0] total_workout_time; 
    wire [1:0] fsm_state;
    wire [5:0] fsm_time_remaining;
    wire [7:0] fsm_exc_num;
    wire fsm_buzzer_enable;

    reg  display_enable;
    reg  [15:0] buzzer_freq_count; 


  
    Clock clk_divider_1hz (
        .newClock(clk_1hz),
        .clk(CLK_40MHZ),
        .cnt(20000000)
    );

    Clock clk_divider_500hz (
        .newClock(clk_500hz),
        .clk(CLK_40MHZ),
        .cnt(40000)
    );

    calcT calculator (
        .W(W), .Cal(CAL), .MET(MET), .G(G),
        .T(total_workout_time)
    );


    wire start_clean, skip_clean, reset_clean;

    Debouncer start_debouncer (
        .clk(clk_500hz),
        .btn_in(START),       
        .btn_out(start_clean) 
    );

    Debouncer skip_debouncer (
        .clk(clk_500hz),
        .btn_in(SKIP),
        .btn_out(skip_clean)
    );

    Debouncer reset_debouncer (
        .clk(clk_500hz),
        .btn_in(RST),
        .btn_out(reset_clean)
    );



    FSM fsm (
        .buzzer(fsm_buzzer_enable),
        .state(fsm_state),
        .time_remaining(fsm_time_remaining),
        .exc_num(fsm_exc_num),
        .clk(clk_1hz),
        .start(start_clean),
        .reset(reset_clean),
        .skip(skip_clean),
        .inp_time(total_workout_time)
    );

    
    sevenSegment display_driver (
        .SEG_SEL(SEG_SEL),
        .SEG_DATA(SEG_DATA),
        .twoLeft(fsm_exc_num),
        .twoRight(fsm_time_remaining),
        .enable(display_enable),
        .clk(clk_500hz)
    );

    
    buzzer tone_generator (
        .buz(BUZ),
        .clk(CLK_40MHZ),
        .count(buzzer_freq_count),
        .enable(fsm_buzzer_enable),
        .total(40000000) 
    );

   
    always @(*) begin
        case (fsm_state)
            2'd1: begin 
                display_enable = 1;
                buzzer_freq_count = 40000; 
            end
            2'd2: begin 
                display_enable = 1;
                buzzer_freq_count = 30000; 
            end
            2'd3: begin
                display_enable = 1; 
                buzzer_freq_count = 25000; 
            end
            default: begin 
                display_enable = 1; 
                buzzer_freq_count = 40000;
            end
        endcase
    end

endmodule

module buzzer(
    input clk,
    input [20:0] count,   // pitch
    input enable,
    input [40:0] total,   // duration
    output reg buz = 0
);

    reg [20:0] cnt = 0;
    reg [40:0] tot = 0;

    always @(posedge clk) begin
        if (enable && tot < total) begin 
            tot <= tot + 1;
            cnt <= cnt + 1;
            if (cnt == count) begin
                cnt <= 0;
                buz <= ~buz;
            end
        end else begin
            buz <= 0;
            cnt <= 0;
            tot <= 0;
        end
    end

endmodule

module FSM(buzzer, state, time_remaining, exc_num, clk, start, reset, skip, inp_time);

    // state
	parameter READING = 0;
	parameter EXERCISE = 1;
	parameter REST = 2;
	parameter FINISH = 3;

    // time
	parameter EXC_TIME = 45;
	parameter REST_TIME = 15;

    // inputs
	input clk, start, reset, skip;
	input [7:0] inp_time;

    // outputs
	output reg buzzer;
	output reg [1:0] state;
	output reg [5:0] time_remaining;
	output reg [7:0] exc_num;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= READING;
            time_remaining <= 0;
            exc_num <= 0;
            buzzer <= 0;
        end else begin
            buzzer <= 0;

            if (skip) begin
                case (state)
                    EXERCISE: begin 
                        state <= REST;
                        time_remaining <= REST_TIME;
                        exc_num <= exc_num - 1; 
                        buzzer <= 1; 
                    end
                    REST: begin 
                        state <= EXERCISE;
                        time_remaining <= EXC_TIME;
                        buzzer <= 1;
                    end
                endcase
            end else begin

                case (state)
                    READING: begin
                        exc_num <= inp_time;
                        time_remaining <= 0;
                        if (start && inp_time > 0) begin
                            state <= EXERCISE;
                            time_remaining <= EXC_TIME;
                        end
                    end

                    EXERCISE: begin
                        if (time_remaining > 0) begin
                            time_remaining <= time_remaining - 1;
                        end else begin
                            if (exc_num - 1 > 0) begin
                                state <= REST;
                                time_remaining <= REST_TIME;
                                exc_num <= exc_num - 1;
                                buzzer <= 1;
                            end else begin
                                state <= FINISH;
                            end
                        end
                    end

                    REST: begin
                        if (time_remaining > 0) begin
                            time_remaining <= time_remaining - 1;
                        end else begin
                            state <= EXERCISE;
                            time_remaining <= EXC_TIME;
                            buzzer <= 1;
                        end
                    end

                    FINISH: begin
                        buzzer <= 1; 
                        state <= FINISH;
                    end
                endcase
            end
        end
    end

endmodule

module Clock(newClock ,clk,cnt);
	input clk;
	output newClock;
	reg newClock = 0;
	input [30:0] cnt;
	
	reg [30:0]counter = 0;
	
	

	always @(posedge clk) begin
		counter <= counter +1;
		if(counter == cnt) begin
			newClock <= ~newClock;
			counter <= 0;
		end
	end

endmodule

module sevenSegment(SEG_SEL,SEG_DATA, twoLeft,twoRight,enable,clk);
	output reg [4:0] SEG_SEL;
	output reg [7:0] SEG_DATA;
	input [6:0] twoLeft;
	input [6:0] twoRight;
	input enable;
	input clk;
	reg [3:0]left_left;
	reg [3:0]left_right;
	reg [3:0]right_left;
	reg [3:0]right_right;
	
	reg [1:0] counter = 0;
	
	always @(twoLeft) begin
		if(twoLeft >= 90) begin
			left_left = 9;
			left_right = twoLeft -90;
		end
		else if(twoLeft >= 80) begin
			left_left = 8;
			left_right = twoLeft -80;
		end
		else if(twoLeft >= 70) begin
			left_left = 7;
			left_right = twoLeft -70;
		end
		else if(twoLeft >= 60) begin
			left_left = 6;
			left_right = twoLeft -60;
		end
		else if(twoLeft >= 50) begin
			left_left = 5;
			left_right = twoLeft -50;
		end
		else if(twoLeft >= 40) begin
			left_left = 4;
			left_right = twoLeft -40;
		end
		else if(twoLeft >= 30) begin
			left_left = 3;
			left_right = twoLeft -30;
		end
		else if(twoLeft >= 20) begin
			left_left = 2;
			left_right = twoLeft -20;
		end
		else if(twoLeft >= 10) begin
			left_left = 1;
			left_right = twoLeft -10;
		end
		else if(twoLeft >= 0) begin
			left_left = 0;
			left_right = twoLeft;
		end
	end
	
	
	always @(twoRight) begin
		if(twoRight >= 90) begin
			right_left = 9;
			right_right = twoRight -90;
		end
		else if(twoRight >= 80) begin
			right_left = 8;
			right_right = twoRight -80;
		end
		else if(twoRight >= 70) begin
			right_left = 7;
			right_right = twoRight -70;
		end
		else if(twoRight >= 60) begin
			right_left = 6;
			right_right = twoRight -60;
		end
		else if(twoRight >= 50) begin
			right_left = 5;
			right_right = twoRight -50;
		end
		else if(twoRight >= 40) begin
			right_left = 4;
			right_right = twoRight -40;
		end
		else if(twoRight >= 30) begin
			right_left = 3;
			right_right = twoRight -30;
		end
		else if(twoRight >= 20) begin
			right_left = 2;
			right_right = twoRight -20;
		end
		else if(twoRight >= 10) begin
			right_left = 1;
			right_right = twoRight -10;
		end
		else if(twoRight >= 0) begin
			right_left = 0;
			right_right = twoRight;
		end
	end

	always @(posedge clk) begin
		if(enable == 1) begin
			case(counter)
				2'b00:begin
					SEG_SEL <= 5'b00001;
					counter <= 1;
					case(right_right)
					4'b0000:SEG_DATA <= 8'b00111111;
					4'b0001:SEG_DATA <= 8'b00000011;
					4'b0010:SEG_DATA <= 8'b01011011;
					4'b0011:SEG_DATA <= 8'b01001111;
					4'b0100:SEG_DATA <= 8'b01100110;
					4'b0101:SEG_DATA <= 8'b01101101;
					4'b0110:SEG_DATA <= 8'b01111101;
					4'b0111:SEG_DATA <= 8'b00000111;
					4'b1000:SEG_DATA <= 8'b01111111;
					4'b1001:SEG_DATA <= 8'b01101111;
					endcase
				end
				2'b01:begin
					SEG_SEL <= 5'b00010;
					counter <= 2;
					case(right_left)
					4'b0000:SEG_DATA <= 8'b00111111;
					4'b0001:SEG_DATA <= 8'b00000011;
					4'b0010:SEG_DATA <= 8'b01011011;
					4'b0011:SEG_DATA <= 8'b01001111;
					4'b0100:SEG_DATA <= 8'b01100110;
					4'b0101:SEG_DATA <= 8'b01101101;
					4'b0110:SEG_DATA <= 8'b01111101;
					4'b0111:SEG_DATA <= 8'b00000111;
					4'b1000:SEG_DATA <= 8'b01111111;
					4'b1001:SEG_DATA <= 8'b01101111;
					endcase
				end
				2'b10:begin
					SEG_SEL <= 5'b00100;
					counter <= 3;
					case(left_right)
					4'b0000:SEG_DATA <= 8'b00111111;
					4'b0001:SEG_DATA <= 8'b00000011;
					4'b0010:SEG_DATA <= 8'b01011011;
					4'b0011:SEG_DATA <= 8'b01001111;
					4'b0100:SEG_DATA <= 8'b01100110;
					4'b0101:SEG_DATA <= 8'b01101101;
					4'b0110:SEG_DATA <= 8'b01111101;
					4'b0111:SEG_DATA <= 8'b00000111;
					4'b1000:SEG_DATA <= 8'b01111111;
					4'b1001:SEG_DATA <= 8'b01101111;
					endcase
				end
				2'b11:begin
					SEG_SEL <= 5'b01000;
					counter <= 0;
					case(left_left)
					4'b0000:SEG_DATA <= 8'b00111111;
					4'b0001:SEG_DATA <= 8'b00000011;
					4'b0010:SEG_DATA <= 8'b01011011;
					4'b0011:SEG_DATA <= 8'b01001111;
					4'b0100:SEG_DATA <= 8'b01100110;
					4'b0101:SEG_DATA <= 8'b01101101;
					4'b0110:SEG_DATA <= 8'b01111101;
					4'b0111:SEG_DATA <= 8'b00000111;
					4'b1000:SEG_DATA <= 8'b01111111;
					4'b1001:SEG_DATA <= 8'b01101111;
					endcase
				end
			
			endcase
		end
		else begin
			SEG_DATA <= 0;
		end
	end

endmodule

module Debouncer (
    input  clk,      
    input  btn_in,    
    output btn_out    
);

    reg [2:0] shift_reg;
    always @(posedge clk) begin
        shift_reg <= {shift_reg[1:0], btn_in};
    end
   
    wire signal = shift_reg[2] & shift_reg[1] & shift_reg[0];

   
    reg old_signal;
    always @(posedge clk) begin
        old_signal <= signal;
    end
    
    assign btn_out = signal & ~old_signal;

endmodule

module calcT_testbench();

    integer fin, fout;

    reg [7:0] data_in;

    wire [8:0] data_out;


    calcT f1 (
        .W(data_in[7:5]),
        .Cal(data_in[4:3]),
        .MET(data_in[2:1]),
        .G(data_in[0]),
        .T(data_out)
    );


    initial begin
        fin = $fopen("inputs.txt", "r");
        fout = $fopen("outputs.txt", "w");

        while (!$feof(fin)) begin
            $fscanf(fin, "%b\n", data_in);

            #10;

            $fdisplay(fout, "T=%0dmin", data_out);
        end

        $fclose(fin);
        $fclose(fout);
        $finish;
    end

endmodule

module calcT (
    input  wire [2:0] W,
    input  wire [1:0] Cal,
    input  wire [1:0] MET,
    input  wire       G,
    output wire [8:0] T
);

    wire [7:0] w1;
    wire [7:0] shift;
    wire [8:0] wgender;
    wire [8:0] finalw;
    
    reg [7:0] w1_lut [0:31];
    wire [4:0] lut_place = {W, Cal};
    assign w1 = w1_lut[lut_place];

    initial begin
        w1_lut[5'b00000] = 8'd60;
        w1_lut[5'b00001] = 8'd120;
        w1_lut[5'b00010] = 8'd180;
        w1_lut[5'b00011] = 8'd240;
        w1_lut[5'b00100] = 8'd50;
        w1_lut[5'b00101] = 8'd100;
        w1_lut[5'b00110] = 8'd150;
        w1_lut[5'b00111] = 8'd200;
        w1_lut[5'b01000] = 8'd42;
        w1_lut[5'b01001] = 8'd85;
        w1_lut[5'b01010] = 8'd128;
        w1_lut[5'b01011] = 8'd171;
        w1_lut[5'b01100] = 8'd37;
        w1_lut[5'b01101] = 8'd75;
        w1_lut[5'b01110] = 8'd112;
        w1_lut[5'b01111] = 8'd150;
        w1_lut[5'b10000] = 8'd33;
        w1_lut[5'b10001] = 8'd66;
        w1_lut[5'b10010] = 8'd100;
        w1_lut[5'b10011] = 8'd133;
        w1_lut[5'b10100] = 8'd30;
        w1_lut[5'b10101] = 8'd60;
        w1_lut[5'b10110] = 8'd90;
        w1_lut[5'b10111] = 8'd120;
        w1_lut[5'b11000] = 8'd27;
        w1_lut[5'b11001] = 8'd54;
        w1_lut[5'b11010] = 8'd81;
        w1_lut[5'b11011] = 8'd109;
        w1_lut[5'b11100] = 8'd25;
        w1_lut[5'b11101] = 8'd50;
        w1_lut[5'b11110] = 8'd75;
        w1_lut[5'b11111] = 8'd100;
    end

    assign shift   = w1 >>> 3;
    assign wgender = {1'b0, w1} + {1'b0, shift};
    assign finalw  = G ? wgender : {1'b0, w1};
    assign T       = finalw >> MET;

endmodule





