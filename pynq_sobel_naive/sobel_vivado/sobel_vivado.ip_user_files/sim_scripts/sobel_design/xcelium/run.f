-makelib xcelium_lib/xilinx_vip -sv \
  "C:/Xilinx/Vivado/2022.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
  "C:/Xilinx/Vivado/2022.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
  "C:/Xilinx/Vivado/2022.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
  "C:/Xilinx/Vivado/2022.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
  "C:/Xilinx/Vivado/2022.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
  "C:/Xilinx/Vivado/2022.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
  "C:/Xilinx/Vivado/2022.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
  "C:/Xilinx/Vivado/2022.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
  "C:/Xilinx/Vivado/2022.2/data/xilinx_vip/hdl/rst_vip_if.sv" \
-endlib
-makelib xcelium_lib/xpm -sv \
  "C:/Xilinx/Vivado/2022.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
  "C:/Xilinx/Vivado/2022.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
  "C:/Xilinx/Vivado/2022.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \
-endlib
-makelib xcelium_lib/xpm \
  "C:/Xilinx/Vivado/2022.2/data/ip/xpm/xpm_VCOMP.vhd" \
-endlib
-makelib xcelium_lib/axi_infrastructure_v1_1_0 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/axi_vip_v1_1_13 -sv \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/ffc2/hdl/axi_vip_v1_1_vl_rfs.sv" \
-endlib
-makelib xcelium_lib/processing_system7_vip_v1_0_15 -sv \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/ee60/hdl/processing_system7_vip_v1_0_vl_rfs.sv" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/sobel_design/ip/sobel_design_processing_system7_0_0/sim/sobel_design_processing_system7_0_0.v" \
-endlib
-makelib xcelium_lib/lib_pkg_v1_0_2 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/0513/hdl/lib_pkg_v1_0_rfs.vhd" \
-endlib
-makelib xcelium_lib/fifo_generator_v13_2_7 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/83df/simulation/fifo_generator_vlog_beh.v" \
-endlib
-makelib xcelium_lib/fifo_generator_v13_2_7 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/83df/hdl/fifo_generator_v13_2_rfs.vhd" \
-endlib
-makelib xcelium_lib/fifo_generator_v13_2_7 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/83df/hdl/fifo_generator_v13_2_rfs.v" \
-endlib
-makelib xcelium_lib/lib_fifo_v1_0_16 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/6c82/hdl/lib_fifo_v1_0_rfs.vhd" \
-endlib
-makelib xcelium_lib/lib_srl_fifo_v1_0_2 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/51ce/hdl/lib_srl_fifo_v1_0_rfs.vhd" \
-endlib
-makelib xcelium_lib/lib_cdc_v1_0_2 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/ef1e/hdl/lib_cdc_v1_0_rfs.vhd" \
-endlib
-makelib xcelium_lib/axi_datamover_v5_1_29 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/2237/hdl/axi_datamover_v5_1_vh_rfs.vhd" \
-endlib
-makelib xcelium_lib/axi_sg_v4_1_15 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/751a/hdl/axi_sg_v4_1_rfs.vhd" \
-endlib
-makelib xcelium_lib/axi_dma_v7_1_28 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/70c4/hdl/axi_dma_v7_1_vh_rfs.vhd" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/sobel_design/ip/sobel_design_axi_dma_0_0/sim/sobel_design_axi_dma_0_0.vhd" \
  "../../../bd/sobel_design/ip/sobel_design_axi_dma_1_0/sim/sobel_design_axi_dma_1_0.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_flow_control_loop_pipe_sequential_init.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_image_in_RAM_1P_LUTRAM_1R1W.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_image_out_RAM_AUTO_1R1W.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_mac_muladd_9ns_8ns_9ns_15_4_1.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_mul_9ns_9ns_15_1_1.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_mul_64ns_66ns_129_5_1.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_mul_mul_10ns_11ns_21_4_1.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_mul_mul_15s_8ns_15_4_1.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_mux_32_8_1_1.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_regslice_both.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_sobel_Pipeline_VITIS_LOOP_39_1_VITIS_LOOP_40_2.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_sobel_Pipeline_VITIS_LOOP_52_3_VITIS_LOOP_53_4.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_sobel_Pipeline_VITIS_LOOP_85_5_VITIS_LOOP_86_6.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel_urem_10ns_3ns_2_14_1.vhd" \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/5e33/hdl/vhdl/sobel.vhd" \
  "../../../bd/sobel_design/ip/sobel_design_sobel_0_2/sim/sobel_design_sobel_0_2.vhd" \
-endlib
-makelib xcelium_lib/generic_baseblocks_v2_1_0 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/b752/hdl/generic_baseblocks_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/axi_register_slice_v2_1_27 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/f0b4/hdl/axi_register_slice_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/axi_data_fifo_v2_1_26 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/3111/hdl/axi_data_fifo_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/axi_crossbar_v2_1_28 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/c40e/hdl/axi_crossbar_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/sobel_design/ip/sobel_design_xbar_0/sim/sobel_design_xbar_0.v" \
-endlib
-makelib xcelium_lib/proc_sys_reset_v5_0_13 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/8842/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/sobel_design/ip/sobel_design_rst_ps7_0_100M_0/sim/sobel_design_rst_ps7_0_100M_0.vhd" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/sobel_design/ip/sobel_design_xbar_1/sim/sobel_design_xbar_1.v" \
-endlib
-makelib xcelium_lib/axi_protocol_converter_v2_1_27 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/aeb3/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/sobel_design/ip/sobel_design_auto_pc_0/sim/sobel_design_auto_pc_0.v" \
-endlib
-makelib xcelium_lib/axi_clock_converter_v2_1_26 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/b8be/hdl/axi_clock_converter_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/blk_mem_gen_v8_4_5 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/25a8/simulation/blk_mem_gen_v8_4.v" \
-endlib
-makelib xcelium_lib/axi_dwidth_converter_v2_1_27 \
  "../../../../sobel_vivado.gen/sources_1/bd/sobel_design/ipshared/4675/hdl/axi_dwidth_converter_v2_1_vl_rfs.v" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/sobel_design/ip/sobel_design_auto_us_0/sim/sobel_design_auto_us_0.v" \
  "../../../bd/sobel_design/ip/sobel_design_auto_us_1/sim/sobel_design_auto_us_1.v" \
  "../../../bd/sobel_design/ip/sobel_design_auto_pc_1/sim/sobel_design_auto_pc_1.v" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../bd/sobel_design/sim/sobel_design.vhd" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  glbl.v
-endlib

