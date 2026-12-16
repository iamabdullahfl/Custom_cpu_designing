module ALU_4_BIT(result,cout,cin,s0,s1,s2,a,b);

output [3:0] result;
output cout;

input cin;
input s0,s1,s2;
input [3:0] a,b;

wire [3:0] ma;
wire [3:0] nb;
wire [3:0] au;
wire [3:0] andab,orab,xorab,nota;
wire [3:0] y;

not (nb[0],b[0]);
not (nb[1],b[1]);
not (nb[2],b[2]);
not (nb[3],b[3]);

mux_4_1 mux0(ma[0],b[0],nb[0],1'b0,1'b1,s0,s1);
mux_4_1 mux1(ma[1],b[1],nb[1],1'b0,1'b1,s0,s1);
mux_4_1 mux2(ma[2],b[2],nb[2],1'b0,1'b1,s0,s1);
mux_4_1 mux3(ma[3],b[3],nb[3],1'b0,1'b1,s0,s1);

adder_4_bit add0(au,cout,a,ma,cin);

and (andab[0],a[0],b[0]);
and (andab[1],a[1],b[1]);
and (andab[2],a[2],b[2]);
and (andab[3],a[3],b[3]);
or (orab[0],a[0],b[0]);
or (orab[1],a[1],b[1]);
or (orab[2],a[2],b[2]);
or (orab[3],a[3],b[3]);
xor (xorab[0],a[0],b[0]);
xor (xorab[1],a[1],b[1]);
xor (xorab[2],a[2],b[2]);
xor (xorab[3],a[3],b[3]);
not (nota[0],a[0]);
not (nota[1],a[1]);
not (nota[2],a[2]);
not (nota[3],a[3]);

mux_4_1 lmux0(y[0],andab[0],orab[0],xorab[0],nota[0],s0,s1);
mux_4_1 lmux1(y[1],andab[1],orab[1],xorab[1],nota[1],s0,s1);
mux_4_1 lmux2(y[2],andab[2],orab[2],xorab[2],nota[2],s0,s1);
mux_4_1 lmux3(y[3],andab[3],orab[3],xorab[3],nota[3],s0,s1);

mux_2_1 fm(result,au,y,s2);

endmodule
