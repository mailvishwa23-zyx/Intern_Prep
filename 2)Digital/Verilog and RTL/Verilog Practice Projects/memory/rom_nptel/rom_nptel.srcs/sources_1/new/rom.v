`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.09.2025 08:50:12
// Design Name: 
// Module Name: rom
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


module rom(addr,data,rd_en,cs);
input [9:0] addr;
inout [7:0] data;
input rd_en,cs;
reg [7:0] mem [1023:0];
reg [7:0] d_out;
assign data=(rd_en&&cs)?d_out:8'bz;
always@(*)
if(rd_en && cs) d_out=mem[addr];
endmodule
