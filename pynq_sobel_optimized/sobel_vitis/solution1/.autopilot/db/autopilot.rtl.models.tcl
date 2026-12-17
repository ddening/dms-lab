set SynModuleInfo {
  {SRCNAME sobel_Pipeline_VITIS_LOOP_57_1_VITIS_LOOP_58_2 MODELNAME sobel_Pipeline_VITIS_LOOP_57_1_VITIS_LOOP_58_2 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_57_1_VITIS_LOOP_58_2
    SUBMODULES {
      {MODELNAME sobel_urem_10ns_3ns_2_14_1 RTLNAME sobel_urem_10ns_3ns_2_14_1 BINDTYPE op TYPE urem IMPL auto LATENCY 13 ALLOW_PRAGMA 1}
      {MODELNAME sobel_mul_mul_10ns_11ns_21_4_1 RTLNAME sobel_mul_mul_10ns_11ns_21_4_1 BINDTYPE op TYPE all IMPL dsp48 LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME sobel_flow_control_loop_pipe_sequential_init RTLNAME sobel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME sobel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME sobel_Pipeline_VITIS_LOOP_70_3 MODELNAME sobel_Pipeline_VITIS_LOOP_70_3 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_70_3}
  {SRCNAME sobel_Pipeline_VITIS_LOOP_83_5 MODELNAME sobel_Pipeline_VITIS_LOOP_83_5 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_83_5
    SUBMODULES {
      {MODELNAME sobel_mul_64ns_66ns_129_5_1 RTLNAME sobel_mul_64ns_66ns_129_5_1 BINDTYPE op TYPE mul IMPL auto LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME sobel_mux_32_8_1_1 RTLNAME sobel_mux_32_8_1_1 BINDTYPE op TYPE mux IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME sobel_Pipeline_VITIS_LOOP_118_6 MODELNAME sobel_Pipeline_VITIS_LOOP_118_6 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_118_6}
  {SRCNAME sobel_Pipeline_VITIS_LOOP_131_7 MODELNAME sobel_Pipeline_VITIS_LOOP_131_7 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_131_7}
  {SRCNAME sobel MODELNAME sobel RTLNAME sobel IS_TOP 1
    SUBMODULES {
      {MODELNAME sobel_linebuffer_RAM_1WNR_AUTO_1R1W RTLNAME sobel_linebuffer_RAM_1WNR_AUTO_1R1W BINDTYPE storage TYPE ram_1wnr IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME sobel_linebuffer_3_RAM_AUTO_1R1W RTLNAME sobel_linebuffer_3_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME sobel_regslice_both RTLNAME sobel_regslice_both BINDTYPE interface TYPE interface_regslice INSTNAME sobel_regslice_both_U}
    }
  }
}
