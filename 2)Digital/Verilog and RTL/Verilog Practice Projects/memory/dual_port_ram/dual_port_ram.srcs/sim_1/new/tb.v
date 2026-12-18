`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.09.2025 10:40:07
// Design Name: 
// Module Name: tb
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


module tb();
reg [7:0]data_a,data_b;
reg[5:0] addr_a,addr_b;
reg we_a,we_b,clk;
wire [7:0] q_a,q_b;
dual_port_ram DUT (data_a,data_b,addr_a,addr_b,we_a,we_b,clk,q_a,q_b);
initial
begin
clk=1'b1;
forever #50 clk=~clk;
end
initial
begin
//write the hex 55 to address 01 through port A
data_a=8'h55;
addr_a=6'h01;

//write the hex 66 to address 02 through port B
data_b=8'h66;
addr_b=6'h02;

//enable port A and B write
we_a=1'b1; we_b=1'b1;

#100

//read data from address 02 from port A
addr_a=6'h02;

//read data from address 01 from port B
addr_b=6'h01;

//enable port A and B read
we_a=1'b0; we_b=1'b0;

#100;

$stop;
end
endmodule
