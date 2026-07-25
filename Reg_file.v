`timescale 1ns / 1ps



module Reg_file(input clk,rst,input [4:0] A1,A2,A3,input [31:0] WD3,input WE3,output [31:0] RD1,RD2);
reg [31:0] reg2 [31:0];
integer i;
assign RD1=(rst==1'b0)? 32'd0:reg2[A1];
assign RD2=(rst==1'b0)? 32'd0:reg2[A2];
always@(posedge clk) begin
if(WE3) 
reg2[A3]<=WD3;
end
initial begin
    for(i=0;i<32;i=i+1)
        reg2[i]=32'd0;

reg2[5]=32'd5;
reg2[6]=32'd3;
end

endmodule
