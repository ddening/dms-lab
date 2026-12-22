set SynModuleInfo {
  {SRCNAME sobel_Pipeline_VITIS_LOOP_35_1 MODELNAME sobel_Pipeline_VITIS_LOOP_35_1 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_35_1
    SUBMODULES {
      {MODELNAME sobel_flow_control_loop_pipe_sequential_init RTLNAME sobel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME sobel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME sobel_Pipeline_VITIS_LOOP_46_2 MODELNAME sobel_Pipeline_VITIS_LOOP_46_2 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_46_2}
  {SRCNAME sobel_Pipeline_VITIS_LOOP_63_4 MODELNAME sobel_Pipeline_VITIS_LOOP_63_4 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_63_4}
  {SRCNAME sobel_Pipeline_VITIS_LOOP_76_5 MODELNAME sobel_Pipeline_VITIS_LOOP_76_5 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_76_5
    SUBMODULES {
      {MODELNAME sobel_sparsemux_7_2_8_1_1 RTLNAME sobel_sparsemux_7_2_8_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
    }
  }
  {SRCNAME sobel_Pipeline_VITIS_LOOP_138_6 MODELNAME sobel_Pipeline_VITIS_LOOP_138_6 RTLNAME sobel_sobel_Pipeline_VITIS_LOOP_138_6}
  {SRCNAME sobel MODELNAME sobel RTLNAME sobel IS_TOP 1
    SUBMODULES {
      {MODELNAME sobel_linebuffer_RAM_AUTO_1R1W RTLNAME sobel_linebuffer_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME sobel_gmem0_m_axi RTLNAME sobel_gmem0_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME sobel_gmem1_m_axi RTLNAME sobel_gmem1_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME sobel_control_s_axi RTLNAME sobel_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
