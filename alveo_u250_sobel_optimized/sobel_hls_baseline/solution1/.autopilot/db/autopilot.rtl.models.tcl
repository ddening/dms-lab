set SynModuleInfo {
  {SRCNAME sobel_Outline_VITIS_LOOP_32_1 MODELNAME sobel_Outline_VITIS_LOOP_32_1 RTLNAME sobel_sobel_Outline_VITIS_LOOP_32_1}
  {SRCNAME sobel_Outline_VITIS_LOOP_44_3 MODELNAME sobel_Outline_VITIS_LOOP_44_3 RTLNAME sobel_sobel_Outline_VITIS_LOOP_44_3}
  {SRCNAME sobel MODELNAME sobel RTLNAME sobel IS_TOP 1
    SUBMODULES {
      {MODELNAME sobel_linebuffer_RAM_AUTO_1R1W RTLNAME sobel_linebuffer_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME sobel_gmem0_m_axi RTLNAME sobel_gmem0_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME sobel_gmem1_m_axi RTLNAME sobel_gmem1_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME sobel_control_s_axi RTLNAME sobel_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
