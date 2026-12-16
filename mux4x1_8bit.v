module mux_4x1_8bit(Y,A,B,C,D,S0,S1);

output [7:0] Y;
input [7:0] A, B, C, D;
input S0, S1;

wire N0, N1;
wire [7:0] W0, W1, W2, W3;

not n1(N0, S0);
not n2(N1, S1);

and a1(W0[0], A[0], N0, N1);
and a2(W0[1], A[1], N0, N1);
and a3(W0[2], A[2], N0, N1);
and a4(W0[3], A[3], N0, N1);
and a5(W0[4], A[4], N0, N1);
and a6(W0[5], A[5], N0, N1);
and a7(W0[6], A[6], N0, N1);
and a8(W0[7], A[7], N0, N1);

and a9(W1[0], B[0], S0, N1);
and a10(W1[1], B[1], S0, N1);
and a11(W1[2], B[2], S0, N1);
and a12(W1[3], B[3], S0, N1);
and a13(W1[4], B[4], S0, N1);
and a14(W1[5], B[5], S0, N1);
and a15(W1[6], B[6], S0, N1);
and a16(W1[7], B[7], S0, N1);

and a17(W2[0], C[0], N0, S1);
and a18(W2[1], C[1], N0, S1);
and a19(W2[2], C[2], N0, S1);
and a20(W2[3], C[3], N0, S1);
and a21(W2[4], C[4], N0, S1);
and a22(W2[5], C[5], N0, S1);
and a23(W2[6], C[6], N0, S1);
and a24(W2[7], C[7], N0, S1);

and a25(W3[0], D[0], S0, S1);
and a26(W3[1], D[1], S0, S1);
and a27(W3[2], D[2], S0, S1);
and a28(W3[3], D[3], S0, S1);
and a29(W3[4], D[4], S0, S1);
and a30(W3[5], D[5], S0, S1);
and a31(W3[6], D[6], S0, S1);
and a32(W3[7], D[7], S0, S1);

or o1(Y[0], W0[0], W1[0], W2[0], W3[0]);
or o2(Y[1], W0[1], W1[1], W2[1], W3[1]);
or o3(Y[2], W0[2], W1[2], W2[2], W3[2]);
or o4(Y[3], W0[3], W1[3], W2[3], W3[3]);
or o5(Y[4], W0[4], W1[4], W2[4], W3[4]);
or o6(Y[5], W0[5], W1[5], W2[5], W3[5]);
or o7(Y[6], W0[6], W1[6], W2[6], W3[6]);
or o8(Y[7], W0[7], W1[7], W2[7], W3[7]);

endmodule
