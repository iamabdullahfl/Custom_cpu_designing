module mux_2_1(o,i0,i1,s);
output [3:0] o;
input [3:0] i0,i1;
input s;
wire ns;
wire [3:0] a1,a2;

not n1(ns,s);

and g10(a1[0],i0[0],ns);
and g11(a1[1],i0[1],ns);
and g12(a1[2],i0[2],ns);
and g13(a1[3],i0[3],ns);

and g20(a2[0],i1[0],s);
and g21(a2[1],i1[1],s);
and g22(a2[2],i1[2],s);
and g23(a2[3],i1[3],s);

or o0(o[0],a1[0],a2[0]);
or o1(o[1],a1[1],a2[1]);
or o2(o[2],a1[2],a2[2]);
or o3(o[3],a1[3],a2[3]);
endmodule
