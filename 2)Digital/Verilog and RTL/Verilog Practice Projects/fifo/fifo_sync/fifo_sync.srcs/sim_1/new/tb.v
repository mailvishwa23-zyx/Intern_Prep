`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.09.2025 09:03:46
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
parameter FIFO_DEPTH=8;
parameter DATA_WIDTH=32;

reg clk=0;
reg rst_n,cs,wr_en,rd_en;
reg [DATA_WIDTH-1:0] data_in;
wire [DATA_WIDTH-1:0] data_out;
wire empty,full;

fifo_sync DUT (clk, rst_n, cs,  wr_en, rd_en,  data_in,data_out, empty,  full);

integer i;

always begin #5 clk=~clk; end

task write_data(input [DATA_WIDTH-1:0] d_in);
begin
@(posedge clk);
cs=1;
wr_en=1;
data_in=d_in;
$display($time," write_data data_in=%0d", data_in);
@(posedge clk);
cs=1; wr_en=0;
end
endtask


task read_data();
begin
@(posedge clk);
cs=1;
rd_en=1;
$display($time," read_data data_out=%0d", data_out);
@(posedge clk);
cs=1; rd_en=0;
end
endtask

initial 
begin
#1;
rst_n=0;rd_en=0;wr_en=0;

@(posedge clk)
rst_n=1;
$display($time,"\n SCENARIO 1");
write_data(1);
write_data(10);
write_data(100);
read_data();
read_data();
read_data();

$display($time,"\n SCENARIO 2");
for(i=0;i<FIFO_DEPTH;i=i+1)
begin
write_data(2**i);
read_data();
end

$display($time,"\n SCENARIO 3");
for(i=0;i<FIFO_DEPTH;i=i+1)
write_data(2**i);

for(i=0;i<FIFO_DEPTH;i=i+1)
read_data();

#40 $finish;
end

endmodule
