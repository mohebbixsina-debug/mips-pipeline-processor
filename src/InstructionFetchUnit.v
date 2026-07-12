`timescale 1ns / 1ps
module InstructionFetchUnit(Instruction, Reset, Clk,NewPC,Jump,PCNow,PCNext4,PCWrite);

	wire [31:0] PCAdderOut,PCNext,PCOut;
	input Reset,Clk,Jump,PCWrite;
	input [31:0] NewPC;
	output [31:0] Instruction,PCNext4,PCNow;


	PCAdder adder(PCOut,PCAdderOut);
	ProgramCounter PC(PCNext,PCOut,Reset,Clk,PCWrite);
	InstructionMemory mem(PCOut,Instruction);
	mux_2to1_32bit JumpOrPCNext4Mux(PCNext,PCAdderOut,NewPC,Jump); 

	assign PCNow = PCOut;
	assign PCNext4 = PCAdderOut;

endmodule

