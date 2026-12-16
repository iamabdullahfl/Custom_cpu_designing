module ControlUnit(clk, count_rst,
Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7,
Y8,Y9,Y10,Y11,Y12,Y13,Y14,Y15);

input clk, count_rst;

output Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7;
output Y8,Y9,Y10,Y11,Y12,Y13,Y14,Y15;

wire [0:3] count;

counter c1(count, clk, count_rst);

Decoder4x16 d1(
Y0,Y1,Y2,Y3,Y4,Y5,Y6,Y7,
Y8,Y9,Y10,Y11,Y12,Y13,Y14,Y15,
count[0],count[1],count[2],count[3]
);

endmodule
