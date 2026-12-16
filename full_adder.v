module full_adder(sum,cout,a,b,cin);
output sum,cout;
input a,b,cin;
wire s1,c1,c2;

half_adder h1(a,b,s1,c1);
half_adder h2(s1,cin,sum,c2);
or o1(cout,c1,c2);
endmodule
