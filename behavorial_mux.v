module mux2x1(out,s,i);
input [0:1] i;
input s;
output out;
reg out;
always@(i or s)
case(s)
  1'b0:out=i[0];
  1'b1:out=i[1];
//other method to write this 
// if(s==1'b0)
// out=i[0];
endcase
endmodule 