`timescale 1ns / 1ps
module register4bit(input [3:0] Din,input clk,input reset,input Enable,output reg [3:0] Dout);
    always @(posedge clk or posedge reset) begin
	     if(reset) Dout<=4'b0000;
		  else if(Enable) Dout<=Din;
	  end
endmodule
module FSM_System(input confirm,input [3:0]passInput,input [3:0]dataInput,input Request,input clk,input resetRegs
   ,output [3:0] oddData,output [3:0] evenData,output [3:0] current_state );
	 reg [2:0] nextState,currentState;
	 reg [3:0] storedPassword;
	 wire oddRegEnable = (currentState==3'b110)&&(dataInput[0]==1);
	 wire evenRegEnable=(currentState==3'b110)&&(dataInput[0]==0);
	 register4bit reg1(dataInput,clk,resetRegs,oddRegEnable,oddData);
	 register4bit reg2(dataInput,clk,resetRegs,evenRegEnable,evenData);
	 assign current_state=currentState;
    always@(posedge clk) begin
	    if(!Request) currentState<=3'b000;
       else currentState<=nextState;
	 end
    always @(*) begin
	     case(currentState)
		      3'b000:
				     nextState<=3'b001;
				3'b001:
				  if(confirm) begin
				     if(storedPassword==passInput) begin
					     nextState<=3'b101;
						  end
					end
				3'b101:
				   if(confirm) begin
					   nextState<=3'b110;
						end
				3'b110:
				   nextState<=3'b110;
			endcase
	  end
endmodule
