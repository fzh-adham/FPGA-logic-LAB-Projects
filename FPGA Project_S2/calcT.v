module calcT (
    input wire [2:0] w,
    input wire [1:0] c,
    input wire [1:0] a,
    input wire       g,
    output wire [8:0] T
);

    wire [7:0] w1;       
    wire [7:0] shift;      
    wire [8:0] wgender;       
    wire [8:0] finalw;        
    reg  [8:0] time1;     
    assign w1[0] =(~w[2]& w[1]& w[0] & ~c[1]) |(~w[2]& w[1] & ~w[0] & c[0]) |  //the sop part
                           (w[2]& ~w[0] & ~c[1] & ~c[0]) |(w[2]& ~w[0] & c[1]& c[0]) |
                           (w[2] & w[1]& ~c[1] & ~c[0]) |(w[2]& w[1] & c[1] & ~c[0]);


    assign w1[2] =(~w[2] & ~w[1]& ~w[0]& ~c[0]) |
                           (~w[1]& w[0] & ~c[1]& c[0]) |(w[1] & ~w[0]& ~c[1] & c[0]) |
                           (w[1]& w[0] & c[1] & c[0]) |(~w[2] & ~w[1] & c[1] & ~c[0]) |
                           (~w[2]& w[1] & w[0]& ~c[1] & ~c[0]) |(w[2] & ~w[1] & ~w[0] & c[1]) |
                           (w[2]& ~w[1] & w[0]& ~c[1]) | (w[2] & w[1] & ~w[0]& c[0]);
									
	 assign w1[1] = (~w[1] & w[0] & ~c[0]) | (w[1] & ~w[0] & ~c[0] & ~c[1]) | (~w[2] & w[1] & c[1] & c[0]) |
						(w[1] & w[0] & c[0] & ~c[1]) | (w[2] & ~w[0] & ~c[1] & c[0]) | (w[2] & w[0] & c[1] & ~c[0]);

    assign w1[3] =(~w[2] & ~w[1] & ~w[0]& ~c[1]) |(w[2] & ~w[1]& w[0]) |
                           (~w[1] & w[0] & c[1]& c[0]) |  (w[1]& ~w[0] & ~c[1]& ~c[0]) |
                           (~w[2]& w[1] & w[0] & ~c[1] & c[0]) |  (w[2] & w[1] & w[0] & ~c[0]) |
						   (w[1] & ~w[0] & c[1] & c[0]);

    assign w1[4] = (~w[2] & ~w[1] & ~w[0]) | (~w[1] & w[0] & ~c[0]) |
                           (w[2] & ~w[1]& w[0]) |  (~w[2]& w[1] & w[0] & c[1]) |
                           (w[1] & ~w[0] & ~c[1] & c[0]) |(w[2]& w[1]& ~c[1]) |
                           (w[2]& w[1] & ~w[0] & ~c[0]);

    assign w1[5] =(~w[2] & ~w[1] & ~w[0]) | (~w[2] & ~w[1] & ~c[1]) | (~w[2] & ~c[1] & ~c[0])|
					(w[2] & w[0] & c[0]) | (w[2] & w[1] & c[0]) | (~w[1] & ~w[0] & ~c[0]) | (~w[2]&w[0]&w[1]&~c[0])|
					(w[1] & ~w[0] & c[1] & c[0]);

    assign w1[6] = (~w[2] & ~c[1] & c[0]) |(~w[2] & ~w[1] & c[0]) | (w[2] & c[1] & w[0]) | (w[2] & c[1] & w[1]) |
						(w[2] & c[1] & ~c[0]) | (w[1] & w[0] & c[1] & ~c[0]) | (~w[1] & ~ w[0] & ~c[1] & c[0]);

    assign w1[7] = (~w[2] & ~w[1] & c[1]) | (~w[2] & c[1] & c[0]) | (~w[2] & ~w[0] & c[1]) |
	 (~w[1] & ~w[0] & c[1] & c[0]);

    assign shift= w1 >>> 3; // this is w1/8  for -> (1+0.125(1/8)) 
    assign wgender= {1'b0, w1}+{1'b0, shift}; //+ one more digit 
    assign finalw= g ?wgender: {1'b0, w1};   // choose between 0 and 1 (based on gender)
    always @(*) begin //division by MET
        case (a)
            2'b00: time1 = finalw >>> 0;
            2'b01: time1 = finalw >>> 1;
            2'b10: time1 = finalw >>> 2;
            2'b11: time1 = finalw >>> 3;
            default:time1 = finalw >>> 0;
        endcase
    end
    assign T =time1; 
endmodule