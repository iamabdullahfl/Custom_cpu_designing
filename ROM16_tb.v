module ROM_16x8_tb;
reg [3:0] address;
wire [7:0] data_out;

ROM_16x8 uut(.address(address), .data_out(data_out));

initial
begin
address = 4'd0;  #10;
address = 4'd1;  #10;
address = 4'd2;  #10;
address = 4'd3;  #10;
address = 4'd4;  #10;
address = 4'd5;  #10;
address = 4'd6;  #10;
address = 4'd7;  #10;
address = 4'd8;  #10;
address = 4'd9;  #10;
address = 4'd10; #10;
address = 4'd11; #10;
address = 4'd12; #10;
address = 4'd13; #10;
address = 4'd14; #10;
address = 4'd15; 

end

endmodule
