module my_sum (Ain, Bin, Ci, Sout, Co);

    input [7:0] Ain, Bin;
    input Ci;
    output [7:0] Sout;
    output Co;

    wire [7:0] C;

    bitsum sum1(Ain[0], Bin[0], Ci,   Sout[0], C[0]);
    bitsum sum2(Ain[1], Bin[1], C[0], Sout[1], C[1]);
    bitsum sum3(Ain[2], Bin[2], C[1], Sout[2], C[2]);
    bitsum sum4(Ain[3], Bin[3], C[2], Sout[3], C[3]);
    bitsum sum5(Ain[4], Bin[4], C[3], Sout[4], C[4]);
    bitsum sum6(Ain[5], Bin[5], C[4], Sout[5], C[5]);
    bitsum sum7(Ain[6], Bin[6], C[5], Sout[6], C[6]);
    bitsum sum8(Ain[7], Bin[7], C[6], Sout[7], C[7]);

    assign Co = C[7];

endmodule


module bitsum (A, B, Cin, S, Cout);

    input A, B, Cin;
    output S, Cout;

    wire Res;
    wire c1, c2;

    xor (Res, A, B);
    and (c1, A, B);
    xor (S, Cin, Res);
    and (c2, Cin, Res);
    or  (Cout, c1, c2);

endmodule
