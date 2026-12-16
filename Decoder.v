module Decoder4x16(Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7,Y8,Y9,Y10,Y11,Y12,Y13,Y14,Y15,A,B,C,D);

output Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;
output Y8,Y9,Y10,Y11,Y12,Y13,Y14,Y15;

input A,B,C,D;

wire N0,N1,N2,N3;

not n1(N0,A);
not n2(N1,B);
not n3(N2,C);
not n4(N3,D);

and a1(Y0,N0,N1,N2,N3);
and a2(Y1,N0,N1,N2,D);
and a3(Y2,N0,N1,C,N3);
and a4(Y3,N0,N1,C,D);
and a5(Y4,N0,B,N2,N3);
and a6(Y5,N0,B,N2,D);
and a7(Y6,N0,B,C,N3);
and a8(Y7,N0,B,C,D);
and a9(Y8,A,N1,N2,N3);
and a10(Y9,A,N1,N2,D);
and a11(Y10,A,N1,C,N3);
and a12(Y11,A,N1,C,D);
and a13(Y12,A,B,N2,N3);
and a14(Y13,A,B,N2,D);
and a15(Y14,A,B,C,N3);
and a16(Y15,A,B,C,D);

endmodule
