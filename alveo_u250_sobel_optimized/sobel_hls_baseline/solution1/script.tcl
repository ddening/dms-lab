############################################################
## This file is generated automatically by Vitis HLS.
## Please DO NOT edit it.
## Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
############################################################
open_project sobel_hls_baseline
set_top sobel
add_files sobel.cpp
add_files -tb golden.pgm -cflags "-Wno-unknown-pragmas"
add_files -tb lenna.pgm -cflags "-Wno-unknown-pragmas"
add_files -tb sobel_tb.cpp -cflags "-Wno-unknown-pragmas"
open_solution "solution1" -flow_target vivado
set_part {xcu250-figd2104-2L-e}
create_clock -period 3.33 -name default
config_export -format xo
source "./sobel_hls_baseline/solution1/directives.tcl"
csim_design
csynth_design
cosim_design
export_design -format ip_catalog
