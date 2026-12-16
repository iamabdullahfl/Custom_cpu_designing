module tb_alu_4bit;

reg cin,s0,s1,s2;
reg [3:0] a,b;

wire [3:0] result;
wire cout;

ALU_4_BIT uut(result,cout,cin,s0,s1,s2,a,b);

initial begin

a = 4'b0011;
b = 4'b0101;

s2=1'b0; s1=1'b0; s0=1'b0; cin=1'b0;
#5;

s2=1'b0; s1=1'b0; s0=1'b0; cin=1'b1;
#5;

s2=1'b0; s1=1'b0; s0=1'b1; cin=1'b0;
#5;

s2=1'b0; s1=1'b0; s0=1'b1; cin=1'b1;
#5;
s2=1'b0; s1=1'b1; s0=1'b0; cin=1'b0;
#5;

s2=1'b0; s1=1'b1; s0=1'b0; cin=1'b1;
#5;

s2=1'b0; s1=1'b1; s0=1'b1; cin=1'b0;
#5;

s2=1'b0; s1=1'b1; s0=1'b1; cin=1'b1;
#5;
s2=1'b1; s1=1'b0; s0=1'b0; cin=1'b0;
#5;

s2=1'b1; s1=1'b0; s0=1'b0; cin=1'b1;
#5;

s2=1'b1; s1=1'b0; s0=1'b1; cin=1'b0;
#5;

s2=1'b1; s1=1'b0; s0=1'b1; cin=1'b1;
#5;

s2=1'b1; s1=1'b1; s0=1'b0; cin=1'b0;
#5;

s2=1'b1; s1=1'b1; s0=1'b0; cin=1'b1;
#5;

s2=1'b1; s1=1'b1; s0=1'b1; cin=1'b0;
#5;

s2=1'b1; s1=1'b1; s0=1'b1; cin=1'b1;
#5;

end

endmodule
