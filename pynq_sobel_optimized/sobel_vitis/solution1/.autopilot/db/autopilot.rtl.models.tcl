set SynModuleInfo {
  {SRCNAME sobel MODELNAME sobel RTLNAME sobel IS_TOP 1
    SUBMODULES {
      {MODELNAME sobel_image_out_RAM_AUTO_1R1W RTLNAME sobel_image_out_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME sobel_linebuffer_RAM_AUTO_1R1W RTLNAME sobel_linebuffer_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME sobel_regslice_both RTLNAME sobel_regslice_both BINDTYPE interface TYPE interface_regslice INSTNAME sobel_regslice_both_U}
    }
  }
}
