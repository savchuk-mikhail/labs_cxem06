module test_sum;

    wire Ci, cm, cr;
    wire [7:0] Ain, Bin;
    wire [7:0] res_my, res_ref;

    reg [7:0] Ain_r, Bin_r;
    reg Ci_r;

    my_sum  my_block  (Ain, Bin, Ci, res_my, cm);
    ref_sum ref_block (Ain, Bin, Ci, res_ref, cr);

    initial
    begin
        $display("Time\tAin\tBin\tCi\tres_my\tcm\tres_ref\tcr");
        $monitor("%0t\t%b\t%b\t%b\t%b\t%b\t%b\t%b",
                 $time, Ain, Bin, Ci, res_my, cm, res_ref, cr);

        #500 $finish;
    end

    initial
    begin
        Ain_r = 8'd1;
        #50 Ain_r = 8'd25;
        #50 Ain_r = 8'd100;
        #50 Ain_r = 8'd255;
        #50 Ain_r = 8'd17;
        #50 Ain_r = 8'd64;
        #50 Ain_r = 8'd128;
        #50 Ain_r = 8'd200;
        #50 Ain_r = 8'd75;
        #50 Ain_r = 8'd0;
    end

    initial
    begin
        Bin_r = 8'd2;
        #100 Bin_r = 8'd50;
        #100 Bin_r = 8'd155;
        #100 Bin_r = 8'd255;
        #100 Bin_r = 8'd10;
    end

    initial
    begin
        Ci_r = 1'b0;
        #250 Ci_r = 1'b1;
    end

    assign Ain = Ain_r;
    assign Bin = Bin_r;
    assign Ci = Ci_r;

endmodule
