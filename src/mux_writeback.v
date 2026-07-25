`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 20.07.2026 10:16:47
// Design Name: 
// Module Name: mux_writeback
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


module mux_writeback(    input [31:0] a,
    input [31:0] b,input sel,
    output [31:0] s
    );
assign s=(~sel)?a:b;
endmodule
