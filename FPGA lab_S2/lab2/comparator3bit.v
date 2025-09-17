`timescale 1ns / 1ps

module comparator3bit( input [2:0]A,input [2:0] B,
input LI,input EI,input GI,output LO,output EO,output GO 
    );
    wire [2:0] temp;
	 wire [2:0] w;
    xnor g0(temp[0],A[0],B[0]);
    xnor g1(temp[1],A[1],B[1]);	
    xnor g2(temp[2],A[2],B[2]);
    and g3(EO,temp[0],temp[1],temp[2],EI);
    wire [2:0] bnot;
    not g4(bnot[0],B[0]);
	 not g5(bnot[1],B[1]);
	 not g6(bnot[2],B[2]);
	 and g7(w[1],A[1],bnot[1],temp[2],EI);
	 and g8(w[0],A[0],bnot[0],temp[1],temp[2],EI);
	 and g9(w[2],A[2],bnot[2],EI);
	 or g10(GO,w[1],w[2],w[0],GI);
	 nor g11(LO,EO,GO);
endmodule
module comparator8bit(input [7:0] A,input [7:0]B,input L,input E,input G,output LT,output EQ,output Gt);
     wire [2:0]temp;
	  wire [2:0]temp1;
     comparator3bit instance1(A[7:5],B[7:5],L,E,G,temp[2],temp[1],temp[0]);
	  comparator3bit instance2(A[4:2],B[4:2],temp[2],temp[1],temp[0],temp1[2],temp1[1],temp1[0]);
     comparator3bit instance3({A[1:0],0},{B[1:0],0},temp1[2],temp1[1],temp1[0],LT,EQ,Gt);
endmodule

	  