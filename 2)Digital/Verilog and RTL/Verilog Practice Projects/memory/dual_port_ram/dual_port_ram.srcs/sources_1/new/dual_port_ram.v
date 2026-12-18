`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.09.2025 10:29:52
// Design Name: 
// Module Name: dual_port_ram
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


module dual_port_ram(
//it has two sets of address and data bus
input [7:0] data_a,data_b,
input [5:0] addr_a,addr_b,
input we_a,we_b, //write_enable
input clk,
output reg [7:0] q_a,q_b
    );
    
    //define the ram
    reg[7:0] ram[63:0];
    
    //port a operation
    always@(posedge clk)
    begin
    if(we_a) ram[addr_a]<=data_a;
    else q_a<=ram[addr_a];
    end
    always@(posedge clk)
    begin
    if(we_b) ram[addr_b]<=data_b;
    else q_b<=ram[addr_b];
    end
    
endmodule
