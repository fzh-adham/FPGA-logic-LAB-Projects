`timescale 1ns / 1ps

module JKflipflop(input clk,input J,input K,input reset,output reg Q,output Qnot
    );
	 assign Qnot=~Q;
    always @(negedge clk or posedge reset) begin
	     if(reset)
			   #5 Q<=0;
		else begin
	     case({J,K})
		     2'b00:
			     #5 Q<=Q;
			  2'b01:
			     #5 Q<=0;
			  2'b10:
			     #5 Q<=1;
			  2'b11:
			     #5 Q<=~Q;
         endcase
		end
	end
endmodule

module circuit(input UD,input clk,input reset,output [2:0] Q,output R,output S);
	wire [2:0] Qnot;
	wire temp0,temp1,temp2,temp3,UDnot;
	JKflipflop i1(clk,1,1,reset,Q[0],Qnot[0]);
    assign #10 S=Q[0]&UD;
	 assign #10 UDnot=~UD;
	 assign #10 temp0=UDnot&Qnot[0];
	 assign #10 temp1=temp0|S;
	JKflipflop i2(clk,temp1,temp1,reset,Q[1],Qnot[1]);
	 assign #10 temp2=Q[1]&S;
	 assign #10 R=Qnot[1]&temp0;
	 assign #10 temp3= R|temp2;
	JKflipflop i3(clk,temp3,temp3,reset,Q[2],Qnot[2]);
endmodule 

module bcd2seven_seg(input [2:0] a,output [4:0] SEG_SEL,output reg [7:0] SEG_DATA);
    always @(a)
	    begin
		   case(a)
			  3'b000: SEG_DATA=8'b00111111;
           3'b001: SEG_DATA=8'b00000110;
			  3'b010: SEG_DATA=8'b01011011;
			  3'b011: SEG_DATA=8'b01001111;
			  3'b100: SEG_DATA=8'b01100110;
			  3'b101: SEG_DATA=8'b01101101;
			  3'b110: SEG_DATA=8'b01111101;
			  3'b111: SEG_DATA=8'b00000011;
			  endcase
			end
	assign SEG_SEL=5'b00001;
endmodule
module freqDivider(input clk_in,output reg clk_out);
   reg [25:0] counter=0;
   always @(negedge clk_in) begin
      if(counter==2000000-1) begin
        counter <= 0;		
        clk_out <= ~clk_out;
		end
	   else
		  begin
		    counter<=counter+1;
		  end
	end
endmodule
module counter(input UD,input reset,input clk,output [4:0] SEG_SEL,
  output [7:0]SEG_DATA);
     wire [2:0] Q;
	  wire R,S;
	  wire slowClk;
	  freqDivider fd(clk,slowClk);
	  circuit c(UD,slowClk,reset,Q,R,S);
	  bcd2seven_seg display7seg(Q,SEG_SEL,SEG_DATA);
endmodule 