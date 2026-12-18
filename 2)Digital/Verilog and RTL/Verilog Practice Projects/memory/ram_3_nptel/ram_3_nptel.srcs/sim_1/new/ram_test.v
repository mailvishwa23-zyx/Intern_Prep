`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.09.2025 09:16:56
// Design Name: 
// Module Name: ram_test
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


module ram_test();
reg[9:0]address;
wire[7:0] data_out;
reg[7:0] data_in;
reg write,select;
integer k,myseed;
ram_3 RAM(data_out,data_in,write,select,address);

initial 
begin
for(k=0;k<1024;k=k+1)
begin
data_in=(k+k)%256;
write=1;select=1;
#2 address=k;write=0;select=0;
end
repeat(20)  
begin
#2 address=$random(myseed)%1024;
write=0; select=1;
$display("Address: %5d, Data= %4d", address,data_out);
end
end
initial myseed=35;  
endmodule
