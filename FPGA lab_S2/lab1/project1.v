`timescale 1ns / 1ps


module mux_4to1 (
    input C1,
    input C0,
    input X0,
    input X1,
    input X2,
    input X3,
    output M
);

wire notC0, notC1;
wire and0, and1, and2, and3;

not (notC0, C0);
not (notC1, C1);

and (and0, X0, notC1, notC0);
and (and1, X1, notC1, C0);
and (and2, X2, C1, notC0);
and (and3, X3, C1, C0);

or (M, and0, and1, and2, and3);

endmodule


module encoder (
    input D0,
    input D1,
    input D2,
    input D3,
    output A,
    output B,
	 output v
);

wire notD0, notD1, notD2, notD3;
wire and1;
not 
(notD0, D0),
(notD1, D1),
(notD2, D2),
(notD3, D3);
and (and1, D1, notD2);
or (A, and1, D3);
or (B, D2, D3);
and(v, notD0, notD1, notD2, notD3);
endmodule

module decoder_2to4 (
    input [1:0]A,
	 input EN,
    output [3:0]D
    );

wire notA0, notA1;

not (notA0, A[0]);
not (notA1, A[1]);

and (D[0], notA1, notA0,EN);
and (D[1], notA1, A[0],EN);
and (D[2], A[1], notA0,EN);
and (D[3], A[1], A[0],EN);

endmodule


module decoder4_16(output [15:0] o,input[3:0] i, input EN);
	
	wire [3:0] D;
	
  decoder_2to4 
  d1(.A(i[3:2]), .EN(EN), .D(D)),
  d2(.A(i[1:0]), .EN(D[3]), .D(o[15:12])),
  d3(.A(i[1:0]), .EN(D[2]), .D(o[11:8])),
  d4(.A(i[1:0]), .EN(D[1]), .D(o[7:4])),
  d5(.A(i[1:0]), .EN(D[0]), .D(o[3:0]));
  
    

endmodule


module f(input [3:0] I,output o,input EN);
   wire [15:0]w;
   decoder4_16  d16( .o(w),.i(I),.EN(EN));
	or (o,w[2],w[3],w[5],w[7],w[11],w[13]);
endmodule