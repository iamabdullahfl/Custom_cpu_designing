module ALU_8bit(result,cout,opcode,a,b);

output [7:0] result;
output cout;

input [3:0] opcode;
input [7:0] a,b;

wire [7:0] ma;
wire [7:0] nb;
wire [7:0] au;
wire [7:0] andab,orab,xorab;
wire [7:0] y;

not (nb[0],b[0]);
not (nb[1],b[1]);
not (nb[2],b[2]);
not (nb[3],b[3]);
not (nb[4],b[4]);
not (nb[5],b[5]);
not (nb[6],b[6]);
not (nb[7],b[7]);

mux_4x1_8bit amux(ma,b,nb,8'b00000000,8'b11111111,opcode[0],opcode[1]);

adder_8bit add0(au,cout,a,ma,opcode[3]);

and (andab[0],a[0],b[0]);
and (andab[1],a[1],b[1]);
and (andab[2],a[2],b[2]);
and (andab[3],a[3],b[3]);
and (andab[4],a[4],b[4]);
and (andab[5],a[5],b[5]);
and (andab[6],a[6],b[6]);
and (andab[7],a[7],b[7]);

or (orab[0],a[0],b[0]);
or (orab[1],a[1],b[1]);
or (orab[2],a[2],b[2]);
or (orab[3],a[3],b[3]);
or (orab[4],a[4],b[4]);
or (orab[5],a[5],b[5]);
or (orab[6],a[6],b[6]);
or (orab[7],a[7],b[7]);

xor (xorab[0],a[0],b[0]);
xor (xorab[1],a[1],b[1]);
xor (xorab[2],a[2],b[2]);
xor (xorab[3],a[3],b[3]);
xor (xorab[4],a[4],b[4]);
xor (xorab[5],a[5],b[5]);
xor (xorab[6],a[6],b[6]);
xor (xorab[7],a[7],b[7]);

mux_4x1_8bit lmux(y,andab,orab,xorab,b,opcode[0],opcode[1]);

mux_2x1_8bit fm(result,au,y,opcode[2]);

endmodule
