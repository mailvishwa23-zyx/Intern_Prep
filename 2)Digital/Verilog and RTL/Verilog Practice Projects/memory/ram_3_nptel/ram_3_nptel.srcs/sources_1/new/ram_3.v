`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.09.2025 09:06:39
// Design Name: 
// Module Name: ram_3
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


module ram_3(data_out,data_in,wr,cs,addr);
parameter addr_size=10,word_size=8,memory_size=1024;
input wr,cs;
input [addr_size-1:0] addr;
reg[word_size-1:0] mem [memory_size-1:0];
input [word_size-1:0] data_in;
output [word_size-1:0] data_out;
assign data_out=mem[addr];
always@(*)
if(wr&&cs) mem[addr]=data_in;
 
endmodule
