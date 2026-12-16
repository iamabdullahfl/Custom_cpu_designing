module tb_CPUU;

reg clk;
wire [7:0] result;
wire [3:0] PC;
wire [3:0] AR;
wire [7:0] IR;
wire [7:0] DR;
wire [7:0] AC;
wire [3:0] opcode;

CPU cpuuu(clk, result, PC, AR, IR, DR, AC, opcode);

initial
    begin
        clk = 1'b0;
    end

always #5 clk = ~clk;

endmodule
