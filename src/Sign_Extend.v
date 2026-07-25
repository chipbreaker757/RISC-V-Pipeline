`timescale 1ns / 1ps


module Sign_Extend(input [31:0] In,input[1:0] Immsrc,output [31:0] Imm_Ext);
    assign Imm_Ext =  (Immsrc == 2'b00) ? {{20{In[31]}},In[31:20]} : 
                     (Immsrc == 2'b01) ? {{20{In[31]}},In[31:25],In[11:7]} : 32'h00000000; 


endmodule
