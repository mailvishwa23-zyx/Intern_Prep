`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.10.2025 09:05:07
// Design Name: 
// Module Name: nptel1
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


module nptel1(F,A,B,C,D,clk);
parameter N=10;
output [N-1:0] F;
input [N-1:0] A,B,C,D;
input clk;
reg [N-1:0] L12_x1,L12_x2,L12_D,L23_x3,L23_D,L34_F;

assign F=L34_F;

always@(posedge clk)
begin
L12_x1<= #4 A+B;
L12_x2<= #4 C-D;
L12_D<= D;
end

always@(posedge clk)
begin
L23_x3<= #4 L12_x1+L12_x2;
L23_D<= D;
end

always@(posedge clk)
begin
L34_F=#6 L23_x3*L23_D;
end

endmodule
