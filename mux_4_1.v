module Mux(Y, A, B, C, D, S0, S1);

output [3:0] Y;
input [3:0] A, B, C, D;
input S0, S1;

wire N0, N1;
wire [3:0] W0, W1, W2, W3;


not n1(N0, S0);
not n2(N1, S1);


and a1(W0[0], A[0], N0, N1);
and a2(W0[1], A[1], N0, N1);
and a3(W0[2], A[2], N0, N1);
and a4(W0[3], A[3], N0, N1);

and a5(W1[0], B[0], S0, N1);
and a6(W1[1], B[1], S0, N1);
and a7(W1[2], B[2], S0, N1);
and a8(W1[3], B[3], S0, N1);

and a9(W2[0], C[0], N0, S1);
and a10(W2[1], C[1], N0, S1);
and a11(W2[2], C[2], N0, S1);
and a12(W2[3], C[3], N0, S1);

and a13(W3[0], D[0], S0, S1);
and a14(W3[1], D[1], S0, S1);
and a15(W3[2], D[2], S0, S1);
and a16(W3[3], D[3], S0, S1);


or o1(Y[0], W0[0], W1[0], W2[0], W3[0]);
or o2(Y[1], W0[1], W1[1], W2[1], W3[1]);
or o3(Y[2], W0[2], W1[2], W2[2], W3[2]);
or o4(Y[3], W0[3], W1[3], W2[3], W3[3]);

endmodule
