module calcT_testbench();

    integer fin, fout;

    reg [7:0] data_in;

    wire [8:0] data_out;



    calcT f1 (
        .w(data_in[7:5]),
        .c(data_in[4:3]),
        .a(data_in[2:1]),
        .g(data_in[0]),
        .T(data_out)
    );


    initial begin
        fin = $fopen("inputs.txt", "r");
        fout = $fopen("outputs.txt", "w");

        while (!$feof(fin)) begin
            $fscanf(fin, "%b\n", data_in);

            #10;

            //$fdisplay(fout, "T=%0dmin", data_out);
				$fwrite(fout,"T=%0d\n",data_out);
        end

        $fclose(fin);
        $fclose(fout);
        $finish;
    end

endmodule