module CPU(clk, result, PC, AR, IR, DR, AC, opcode);

input clk;
output reg [7:0] result;
output reg [3:0] PC;
output reg [3:0] AR;
output reg [7:0] IR;
output reg [7:0] DR;
output reg [7:0] AC;
output reg [3:0] opcode;

reg rst;

wire [7:0] mem_out;
wire [7:0] alu_out;
wire cout;
wire [15:0] T;

ControlUnit cu(clk, rst, T[0],T[1],T[2],T[3],T[4],T[5],T[6],T[7],T[8],T[9],T[10],T[11],T[12],T[13],T[14],T[15]);

ROM_16x8 mem(AR, mem_out);

ALU_8bit alu(alu_out, cout, opcode, AC, DR);

initial
    begin
        rst = 1'b0;
        opcode = 4'b0000;
        PC = 4'b0000;
        AR = 4'b0000;
        IR = 8'b00000000;
        DR = 8'b00000000;
        AC = 8'b00000000;
        result = 8'b00000000;
    end

always @(posedge clk)
    begin
        rst <= 0;

        if (T[0])
            AR <= PC;

        if (T[1])
        begin
            IR <= mem_out;
            PC <= PC + 1;
        end

        if (T[2])
        begin
            AR <= IR[3:0];
            opcode <= IR[7:4];
        end

        if (T[3])
            DR <= mem_out;

        if (T[4])
        begin
            if (opcode == 4'b1111)
                mem.memory[AR] <= AC;
            else
            begin
                AC <= alu_out;
                result <= alu_out;
            end
            rst <= 1;
        end
    end

endmodule