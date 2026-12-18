`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.09.2025 08:23:46
// Design Name: 
// Module Name: memory_model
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


module memory_model();
reg [7:0] mem [1023:0];
initial 
begin
$readmemh(mem.data,mem);
$readmemb(mem.data,mem);
end
endmodule
