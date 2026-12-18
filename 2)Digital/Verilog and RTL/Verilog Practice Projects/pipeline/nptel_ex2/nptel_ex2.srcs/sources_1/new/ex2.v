`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.10.2025 08:02:06
// Design Name: 
// Module Name: ex2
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


module ex2(Zout,rs1,rs2,rd,func,addr,clk1,clk2);
input [3:0] rs1,rs2,rd;
input [3:0]func;
input [7:0]addr;
input clk1,clk2;
output [15:0]Zout;

reg [15:0] L12_A,L12_B,L34_Z,L23_Z;
reg [3:0] L12_rd,L12_func,L23_rd;
reg[7:0] L12_addr,L23_addr,L34_addr;

reg [15:0] regbank [0:15];
reg [15:0] mem [0:255];

assign Zout=L34_Z;

always@(posedge clk1)
begin
L12_A<= #2 regbank[rs1];
L12_B<= #2 regbank[rs2];
L12_rd<= #2 rd;
L12_func<= #2 func;
L12_addr<= #2 addr;
end

always@(negedge clk2)
begin
case(func)
0:L23_Z<=#2 L12_A+L12_B;
1:L23_Z<=#2 L12_A-L12_B;
2:L23_Z<=#2 L12_A*L12_B;
3:L23_Z<=#2 L12_A;
4:L23_Z<=#2 L12_B;
5:L23_Z<=#2 L12_A&L12_B;
6:L23_Z<=#2 L12_A|L12_B;
7:L23_Z<=#2 L12_A^L12_B;
8:L23_Z<=#2 -L12_A;
9:L23_Z<=#2 -L12_A;
10:L23_Z<=#2 L12_A>>1;
11:L23_Z<=#2 L12_A<<1;
default:L23_Z<=#2 16'hxxxx;
endcase
L23_rd<=#2 L12_rd;
L23_addr<=#2 L12_addr;
end

always@(posedge clk1)
begin
regbank[L23_rd]<= #2 L23_Z;
L34_addr<=#2 L23_addr;
L34_Z<=#2 L23_Z;
end

always@(negedge clk2)
begin
mem[L34_addr]<=#2 L34_Z;
end

endmodule
