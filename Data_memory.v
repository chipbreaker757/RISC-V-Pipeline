`timescale 1ns / 1ps



module Data_memory(input clk,rst,WE,input [31:0] A,WD,output [31:0] RD);
reg [31:0] Data_mem[1023:0];
    always @ (posedge clk)
    begin
        if(WE)
            Data_mem[A] <= WD;
    end

    assign RD = (~rst) ? 32'd0 : Data_mem[A];

endmodule
