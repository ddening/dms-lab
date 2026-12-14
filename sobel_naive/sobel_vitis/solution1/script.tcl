############################################################
## This file is generated automatically by Vitis HLS.
## Please DO NOT edit it.
## Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
############################################################
open_project sobel_vitis
set_top sobel
add_files hls/sobel/sobel.h
add_files hls/sobel/sobel.cpp
add_files -tb hls/sobel/sobel_tb.cpp -cflags "-Wno-unknown-pragmas -Wno-unknown-pragmas -Wno-unknown-pragmas -Wno-unknown-pragmas" -csimflags "-Wno-unknown-pragmas"
add_files -tb hls/sobel/lenna.pgm -cflags "-Wno-unknown-pragmas -Wno-unknown-pragmas -Wno-unknown-pragmas -Wno-unknown-pragmas" -csimflags "-Wno-unknown-pragmas"
add_files -tb hls/sobel/golden.pgm -cflags "-Wno-unknown-pragmas -Wno-unknown-pragmas -Wno-unknown-pragmas -Wno-unknown-pragmas" -csimflags "-Wno-unknown-pragmas"
open_solution "solution1" -flow_target vivado
set_part {xc7z020-clg400-1}
create_clock -period 10 -name default
config_compile -pipeline_loops 0
config_export -format ip_catalog -output C:/Users/workstation-uni/Desktop/EMS/Lab_02/sobel_naive/ip -rtl verilog
source "./sobel_vitis/solution1/directives.tcl"
csim_design
csynth_design
cosim_design -rtl vhdl
export_design -rtl verilog -format ip_catalog -output C:/Users/workstation-uni/Desktop/EMS/Lab_02/sobel_naive/ip
