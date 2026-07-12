`timescale 1ns / 1ps
module DataMemory(Address, WriteData, Clk, MemWrite, MemRead, ReadData,BHW,ExtendSign); 

    input [31:0] Address; 
    input [31:0] WriteData; 
	input [1:0] BHW;
    input Clk,ExtendSign;
    input MemWrite,MemRead; 		

    output [31:0] ReadData; 
    reg [31:0] 	mem[0:65535];	
      
     
    initial begin
        $readmemb("memory/DATANUMBER.mem", mem);
    end
        
    assign ReadData = (MemRead == 1'b1) ? {mem[Address+3], mem[Address+2], mem[Address+1], mem[Address]} : 32'd0;
    
    always @(posedge Clk)
        if (MemWrite == 1'b1) begin
            {mem[Address+3], mem[Address+2], mem[Address+1], mem[Address]} = WriteData;
        end
    assign Max_num = {mem[2003], mem[2002], mem[2001], mem[2000]};
        
endmodule
