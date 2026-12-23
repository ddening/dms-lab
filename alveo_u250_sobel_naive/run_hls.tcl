open_project sobel_hls
set_top sobel

add_files sobel.cpp
add_files -tb sobel_tb.cpp
add_files -tb lenna.pgm
add_files -tb golden.pgm

open_solution "solution1" -flow_target vivado
set_part {xcu250-figd2104-2L-e}
create_clock -period 10
config_compile -pipeline_loops 0

csim_design
config_export -format xo
csynth_design
export_design -format xo

exit
