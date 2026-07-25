`timescale 1ns / 1ps
`include "mux_writeback.v"
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.07.2026 19:09:18
// Design Name: 
// Module Name: writeback_cycle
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


module writeback_cycle(input clk,rst,
input [31:0] ReadDataW,PCPlus4W,ALUResultW,input ResultSrcW,output [31:0] ResultW
    );
mux_writeback m101(.a(ALUResultW),.b(ReadDataW),.sel(ResultSrW),.s(ResultW));

endmodule

