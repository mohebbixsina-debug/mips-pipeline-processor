`timescale 1ns / 1ps
module pipeline_cpu_tb(
     );

	reg Clk,Reset;

	Controller c(Clk,Reset);
	
	initial begin
		Reset = 1;
		Clk = 0;
		#3 
		Reset = 0;
		#800
		$finish;
	end
	
	always #5 Clk = ~Clk; 	
endmodule
