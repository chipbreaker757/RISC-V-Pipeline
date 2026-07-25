`timescale 1ns / 1ps

`include "mux_execute.v"
`include "ALU.v"
module execute_cycle(input clk,rst,RegwriteE,ResultSrcE,MemWriteE,ALUSrcE,BranchE,input [1:0] ForwardA_E,ForwardB_E,input [2:0] ALUControlE,input [31:0] RD1E,RD2E,PCE,ImmExtE,PCPlus4E,ResultW,input [4:0] RdE,output RegwriteM,PCSrcE,ResultSrcM,MemWriteM,output [31:0] ALUResultM,PCTargetE,WriteDataM,PCPlus4M,output [4:0] RdM);
wire [31:0] SrcBE;
wire [31:0] SrcB_E;
wire [31:0] SrcAE;
wire [31:0] ResultE;
wire zeroE;
Mux_3_by_1 m7(.a(RD1E),.b(ResultW),.c(ALUResultM),.s(ForwardA_E),.d(SrcAE));
Mux_3_by_1 m9(.a(RD2E),.b(ResultW),.c(ALUResultM),.s(ForwardB_E),.d(SrcB_E));
mux_execute m14(.a(SrcB_E),.b(ImmExtE),.sel(ALUSrcE),.s(SrcBE));
ALU a3(.A(SrcAE),.B(SrcBE),.Result(ResultE),.ALUControl(ALUControlE),.OverFlow(),.Carry(),.Zero(zeroE),.Negative());
    PCadder branch_adder (
            .a(PCE),
            .b(ImmExtE),
            .c(PCTargetE)
            );
reg Regwrite_M,ResultSrc_M,MemWrite_M;
reg [31:0] ALUResult_M,WriteData_M,PCPlus4_M;
reg [4:0] Rd_M;
always@(posedge clk or negedge rst) begin
if(rst==1'b0) begin
Regwrite_M<=1'b0;ResultSrc_M<=1'b0;MemWrite_M<=1'b0;
ALUResult_M<=32'b0;WriteData_M<=32'b0;
Rd_M<=5'b0;PCPlus4_M<=32'b0;
end
else begin
Regwrite_M<=RegwriteE;
ResultSrc_M<=ResultSrcE;
MemWrite_M<=MemWriteE;
ALUResult_M<=ResultE;
WriteData_M<=SrcB_E;
Rd_M<=RdE;
PCPlus4_M<=PCPlus4E;
end
end
assign PCSrcE=zeroE&BranchE;
assign RegwriteM=Regwrite_M;
assign ResultSrcM=ResultSrc_M;
assign MemWriteM=MemWrite_M;
assign ALUResultM=ALUResult_M;
assign WriteDataM=WriteData_M;
assign RdM=Rd_M;
assign PCPlus4M=PCPlus4_M;
endmodule
