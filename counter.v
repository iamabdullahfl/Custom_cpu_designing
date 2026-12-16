module counter(count_out, clk, count_rst);
output reg [0:3] count_out;
input count_rst, clk;

initial
    begin
        count_out = 4'b0000;
    end

always @(posedge clk or posedge count_rst)
begin
    if (count_rst == 1)
        count_out <= 4'b0000;
    else
        count_out <= count_out + 1'b1;
end
endmodule
