`timescale 1ns / 1ps

module InstructionMemory(Address, Instruction); 

    input       [31:0]  Address;        // Input Address 
    output   [31:0]  Instruction;    // Instruction at memory location Address
    reg [31:0] mem[0:65535];


    initial
    begin
        $readmemb("memory/INSTRUCTIONS.mem", mem);    

    end
    
    assign Instruction = {mem[Address[15:0]+3], mem[Address[15:0]+2], mem[Address[15:0]+1], mem[Address[15:0]]};
    
endmodule
