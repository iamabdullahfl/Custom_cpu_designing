module counter_4bit_tb;
wire [3:0] Count_Out;
reg Clk;
reg Count_RST;

counter_4bit counter4 (Count_Out, Clk, Count_RST);

initial Clk = 0;
always #5 Clk = ~Clk;
initial begin
Count_RST = 1;
#20;
Count_RST = 0;
#20;
Count_RST = 1;
#20;
Count_RST = 0;
end

endmodule
