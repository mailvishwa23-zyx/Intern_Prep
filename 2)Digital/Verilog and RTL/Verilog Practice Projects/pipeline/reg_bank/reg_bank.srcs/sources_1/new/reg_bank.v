`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.09.2025 11:18:46
// Design Name: 
// Module Name: reg_bank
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


module reg_bank(rdData1,rdData2,wrData,sr1,sr2,dr,write,reset,clk );
output [31:0] rdData1,rdData2;
input [31:0] wrData;
input [4:0] sr1,sr2,dr;
input write,clk,reset;

integer k;

reg [31:0] regfile [0:31];
assign rdData1=regfile[sr1];
assign rdData2=regfile[sr2];

always@(posedge clk)
begin
if(reset)
begin
for(k=0;k<32;k=k+1) regfile[k]<=0;
end
else
begin
if(write)
regfile[dr]<=wrData;
end
end


endmodule
