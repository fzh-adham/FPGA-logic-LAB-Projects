`timescale 1ns / 1ps
module half_adder(input a,input b,output cout,output sum);
     xor  g0(sum,a,b);
	 and  g1(cout,a,b);
endmodule

module full_adder(input a,input b,input c,output sum,output cout);
     wire temp1,temp2,temp3;
	  half_adder ha1(.a(a),.b(b),.cout(temp1),.sum(temp2));
	  half_adder ha2(.a(c),.b(temp2),.cout(temp3),.sum(sum));
	   or finalCarry(cout,temp1,temp3);
endmodule

module adder_substracter2(input a,input b,input sel,input cin,output cout,output sum
    );
	 wire y;
    xor  g(y,b,sel);
	  full_adder fa(.a(a),.b(y),.c(cin),.sum(sum),.cout(cout));
    
endmodule

module add_substract4(input [3:0] a,input [3:0] b,input cin,output cout
    ,output [3:0] S);
	 wire [3:0] c;
	 wire [3:0] temp;
	 adder_substracter2 as1(.a(a[0]),.b(b[0]),.sel(cin),.cin(cin),.cout(c[0]),.sum(S[0]));
	 adder_substracter2 as2(.a(a[1]),.b(b[1]),.sel(cin),.cin(c[0]),.cout(c[1]),.sum(S[1]));
	 adder_substracter2 as3(.a(a[2]),.b(b[2]),.sel(cin),.cin(c[1]),.cout(c[2]),.sum(S[2]));
	 adder_substracter2 as4(.a(a[3]),.b(b[3]),.sel(cin),.cin(c[2]),.cout(c[3]),.sum(S[3]));
	 assign cout=c[3];
endmodule	 