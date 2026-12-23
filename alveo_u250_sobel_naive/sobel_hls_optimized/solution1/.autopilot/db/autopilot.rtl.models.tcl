set SynModuleInfo {
  {SRCNAME sobel_Pipeline_VITIS_LOOP_32_1_VITIS_LOOP_33_2 MODELNAME sobel_Pipeline_VITIS_LOOP_32_1_VITIS_LOOP_33_2 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_32_1_VITIS_LOOP_33_2
    SUBMODULES {
      {MODELNAME sobel_mul_10ns_12ns_21_1_1 RTLNAME sobel_mul_10ns_12ns_21_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME sobel_urem_10ns_3ns_2_14_1 RTLNAME sobel_urem_10ns_3ns_2_14_1 BINDTYPE op TYPE urem IMPL auto LATENCY 13 ALLOW_PRAGMA 1}
      {MODELNAME sobel_mac_muladd_9ns_8ns_9ns_15_4_1 RTLNAME sobel_mac_muladd_9ns_8ns_9ns_15_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME sobel_flow_control_loop_pipe_sequential_init RTLNAME sobel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME sobel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME sobel_Pipeline_VITIS_LOOP_42_3_VITIS_LOOP_43_4 MODELNAME sobel_Pipeline_VITIS_LOOP_42_3_VITIS_LOOP_43_4 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_42_3_VITIS_LOOP_43_4
    SUBMODULES {
      {MODELNAME sobel_mul_64ns_66ns_129_1_1 RTLNAME sobel_mul_64ns_66ns_129_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME sobel_sparsemux_7_2_8_1_1 RTLNAME sobel_sparsemux_7_2_8_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME sobel_mul_9ns_9ns_15_1_1 RTLNAME sobel_mul_9ns_9ns_15_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME sobel_mul_15s_9ns_15_1_1 RTLNAME sobel_mul_15s_9ns_15_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME sobel_Pipeline_VITIS_LOOP_79_5_VITIS_LOOP_80_6 MODELNAME sobel_Pipeline_VITIS_LOOP_79_5_VITIS_LOOP_80_6 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_79_5_VITIS_LOOP_80_6}
  {SRCNAME sobel MODELNAME sobel RTLNAME sobel IS_TOP 1
    SUBMODULES {
      {MODELNAME sobel_local_in_RAM_1P_BRAM_1R1W RTLNAME sobel_local_in_RAM_1P_BRAM_1R1W BINDTYPE storage TYPE ram_1p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME sobel_local_out_RAM_AUTO_1R1W RTLNAME sobel_local_out_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME sobel_gmem0_m_axi RTLNAME sobel_gmem0_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME sobel_gmem1_m_axi RTLNAME sobel_gmem1_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME sobel_control_s_axi RTLNAME sobel_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
