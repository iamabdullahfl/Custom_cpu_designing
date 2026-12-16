module tb_control_unit;

reg clk, count_rst;

wire Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;
wire Y8,Y9,Y10,Y11,Y12,Y13,Y14,Y15;

ControlUnit uut(clk, count_rst,
Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7,
Y8,Y9,Y10,Y11,Y12,Y13,Y14,Y15);

initial
begin
    clk = 0;
    count_rst = 1;
    #10 count_rst = 0;
    
    #40 count_rst = 1; 
    #10 count_rst = 0; 
end

always #5 clk = ~clk;

endmodule
