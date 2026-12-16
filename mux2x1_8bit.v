module mux_2x1_8bit(o,i0,i1,s);
output [7:0] o;
input [7:0] i0,i1;
input s;
wire ns;
wire [7:0] a1,a2;

not n1(ns,s);

and g10(a1[0],i0[0],ns);
and g11(a1[1],i0[1],ns);
and g12(a1[2],i0[2],ns);
and g13(a1[3],i0[3],ns);
and g14(a1[4],i0[4],ns);
and g15(a1[5],i0[5],ns);
and g16(a1[6],i0[6],ns);
and g17(a1[7],i0[7],ns);

and g20(a2[0],i1[0],s);
and g21(a2[1],i1[1],s);
and g22(a2[2],i1[2],s);
and g23(a2[3],i1[3],s);
and g24(a2[4],i1[4],s);
and g25(a2[5],i1[5],s);
and g26(a2[6],i1[6],s);
and g27(a2[7],i1[7],s);

or o0(o[0],a1[0],a2[0]);
or o1(o[1],a1[1],a2[1]);
or o2(o[2],a1[2],a2[2]);
or o3(o[3],a1[3],a2[3]);
or o4(o[4],a1[4],a2[4]);
or o5(o[5],a1[5],a2[5]);
or o6(o[6],a1[6],a2[6]);
or o7(o[7],a1[7],a2[7]);
endmodule
