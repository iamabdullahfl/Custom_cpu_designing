module ROM_16x8(input [3:0] address, output reg [7:0] data_out);

reg [7:0] memory [15:0];

initial
    begin
        memory[0]  = 8'b01111011; //load
        memory[1]  = 8'b00001100; //add
        memory[2]  = 8'b10011010; //sub
        memory[3]  = 8'b11111101; //store
        memory[4]  = 8'b11100000;
        memory[5]  = 8'b00000000;
        memory[6]  = 8'b00000000;
        memory[7]  = 8'b00000000;
        memory[8]  = 8'b00000000;
        memory[9]  = 8'b00000000;
        memory[10] = 8'd3;
        memory[11] = 8'd20;
        memory[12] = 8'd5;
        memory[13] = 8'd24;
        memory[14] = 8'b00000000;
        memory[15] = 8'b00000000;
    end

always @(*)
    begin
        data_out = memory[address];
    end

endmodule
