`timescale 1ns / 1ps
`include "Data_memory.v"
//////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.07.2026 17:32:31
// Design Name: 
// Module Name: memory_cycle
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


module memory_cycle(
input clk,rst,RegwriteM,ResultSrcM,MemWriteM,
input [31:0] ALUResultM,WriteDataM,input [4:0] RdM,
input [31:0] PCPlus4M,
output RegwriteW,ResultSrcW,
output [4:0] RdW,
output [31:0] ReadDataW,PCPlus4W,ALUResultW);
wire [31:0] iniRD;
reg Regwrite_W,ResultSrc_W;
reg [4:0] Rd_W;reg [31:0] PCPlus4_W;
reg [31:0] ReadData_W;
reg [31:0] ALUResult_M;
Data_memory d4(.clk(clk),.rst(rst),.WE(MemWriteM),.A(ALUResultM),.WD(WriteDataM),.RD(iniRD));
always@(posedge clk or negedge rst) begin
if(~rst) begin
Regwrite_W<=1'b0;ResultSrc_W<=1'b0;Rd_W=5'b0;PCPlus4_W<=32'd0;
ReadData_W<=32'd0;ALUResult_M<=32'd0;
end
else begin
Regwrite_W<=RegwriteM;ResultSrc_W<=ResultSrcM;Rd_W=RdM;PCPlus4_W<=PCPlus4M;
ReadData_W<=iniRD;ALUResult_M<=ALUResultM;
end
end
assign RegwriteW=Regwrite_W;assign ResultSrcW=ResultSrc_W;assign RdW=Rd_W;assign PCPlus4W=PCPlus4_W;
assign ReadDataW=ReadData_W;
assign ALUResultW=ALUResult_M;
endmodule
