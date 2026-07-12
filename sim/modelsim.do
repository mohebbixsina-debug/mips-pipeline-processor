vlib work
vlog src/*.v testbench/pipeline_cpu_tb.v
vsim -c pipeline_cpu_tb
run -all
quit
