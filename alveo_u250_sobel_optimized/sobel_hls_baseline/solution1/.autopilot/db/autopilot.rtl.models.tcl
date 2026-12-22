set SynModuleInfo {
  {SRCNAME sobel_Pipeline_VITIS_LOOP_32_1_VITIS_LOOP_33_2 MODELNAME sobel_Pipeline_VITIS_LOOP_32_1_VITIS_LOOP_33_2 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_32_1_VITIS_LOOP_33_2
    SUBMODULES {
      {MODELNAME sobel_urem_10ns_3ns_2_14_1 RTLNAME sobel_urem_10ns_3ns_2_14_1 BINDTYPE op TYPE urem IMPL auto LATENCY 13 ALLOW_PRAGMA 1}
      {MODELNAME sobel_mul_10ns_12ns_21_1_1 RTLNAME sobel_mul_10ns_12ns_21_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME sobel_flow_control_loop_pipe_sequential_init RTLNAME sobel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME sobel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME sobel_Pipeline_VITIS_LOOP_44_3 MODELNAME sobel_Pipeline_VITIS_LOOP_44_3 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_44_3}
  {SRCNAME sobel_Pipeline_VITIS_LOOP_57_5 MODELNAME sobel_Pipeline_VITIS_LOOP_57_5 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_57_5
    SUBMODULES {
      {MODELNAME sobel_mul_64ns_66ns_129_5_1 RTLNAME sobel_mul_64ns_66ns_129_5_1 BINDTYPE op TYPE mul IMPL auto LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME sobel_mul_9ns_11ns_19_1_1 RTLNAME sobel_mul_9ns_11ns_19_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME sobel_sparsemux_7_2_8_1_1 RTLNAME sobel_sparsemux_7_2_8_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
    }
  }
  {SRCNAME sobel_Pipeline_4 MODELNAME sobel_Pipeline_4 RTLNAME sobel_sobel_Pipeline_4}
  {SRCNAME sobel_Pipeline_5 MODELNAME sobel_Pipeline_5 RTLNAME sobel_sobel_Pipeline_5}
  {SRCNAME sobel_Pipeline_VITIS_LOOP_95_6 MODELNAME sobel_Pipeline_VITIS_LOOP_95_6 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_95_6}
  {SRCNAME sobel_Pipeline_VITIS_LOOP_108_7 MODELNAME sobel_Pipeline_VITIS_LOOP_108_7 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_108_7}
  {SRCNAME sobel MODELNAME sobel RTLNAME sobel IS_TOP 1
    SUBMODULES {
      {MODELNAME sobel_linebuffer_RAM_AUTO_1R1W RTLNAME sobel_linebuffer_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME sobel_linebuffer_3_RAM_AUTO_1R1W RTLNAME sobel_linebuffer_3_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME sobel_gmem0_m_axi RTLNAME sobel_gmem0_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME sobel_gmem1_m_axi RTLNAME sobel_gmem1_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME sobel_control_s_axi RTLNAME sobel_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
