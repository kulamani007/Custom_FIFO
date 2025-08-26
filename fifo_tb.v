`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.08.2025 00:52:24
// Design Name: 
// Module Name: fifo_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module fifo_tb( );
reg clk,rst,write_en,read_en;
reg [7:0]din;
wire full, empty, almost_full, almost_empty;
wire [7:0]dout;

FIFO f(.clk(clk), .rst(rst), .write_en(write_en), .read_en(read_en), .din(din), .dout(dout), .full(full), .empty(empty), .almost_full(almost_full), .almost_empty(almost_empty));

initial
begin
clk = 0;
forever #5 clk = ~clk;
end

initial
begin
rst = 1; write_en = 0; read_en = 0; din = 0;
#10 rst = 0;
#10 write_en = 1;
#10 din = 8'd12;
#10 din = 8'd13;
#10 din = 8'd14;
#10 write_en = 0;

#10 read_en = 1;
#100;
#10 read_en = 0;
end
endmodule
