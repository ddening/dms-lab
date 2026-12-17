# This script segment is generated automatically by AutoPilot

set name sobel_mul_64ns_66ns_129_5_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 4 ALLOW_PRAGMA 1
}


set id 29
set name sobel_mux_32_8_1_1
set corename simcore_mux
set op mux
set stage_num 1
set din0_width 8
set din0_signed 0
set din1_width 8
set din1_signed 0
set din2_width 8
set din2_signed 0
set din3_width 2
set din3_signed 0
set dout_width 8
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mux} IMPL {auto} LATENCY 0 ALLOW_PRAGMA 1
}


set op mux
set corename Multiplexer
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_pipemux] == "::AESL_LIB_VIRTEX::xil_gen_pipemux"} {
eval "::AESL_LIB_VIRTEX::xil_gen_pipemux { \
    id ${id} \
    name ${name} \
    corename ${corename} \
    op ${op} \
    reset_level 1 \
    sync_rst true \
    stage_num ${stage_num} \
    din0_width ${din0_width} \
    din0_signed ${din0_signed} \
    din1_width ${din1_width} \
    din1_signed ${din1_signed} \
    din2_width ${din2_width} \
    din2_signed ${din2_signed} \
    din3_width ${din3_width} \
    din3_signed ${din3_signed} \
    dout_width ${dout_width} \
}"
} else {
puts "@W \[IMPL-101\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_pipemux, check your platform lib"
}
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# Native AXIS:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::native_axis_add] == "::AESL_LIB_XILADAPTER::native_axis_add"} {
eval "::AESL_LIB_XILADAPTER::native_axis_add { \
    id 40 \
    name stream_out_V_data_V \
    reset_level 1 \
    sync_rst true \
    corename {stream_out} \
    metadata {  } \
    op interface \
    ports { stream_out_TREADY { I 1 bit } stream_out_TDATA { O 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'stream_out_V_data_V'"
}
}


# Native AXIS:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::native_axis_add] == "::AESL_LIB_XILADAPTER::native_axis_add"} {
eval "::AESL_LIB_XILADAPTER::native_axis_add { \
    id 41 \
    name stream_out_V_keep_V \
    reset_level 1 \
    sync_rst true \
    corename {stream_out} \
    metadata {  } \
    op interface \
    ports { stream_out_TKEEP { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'stream_out_V_keep_V'"
}
}


# Native AXIS:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::native_axis_add] == "::AESL_LIB_XILADAPTER::native_axis_add"} {
eval "::AESL_LIB_XILADAPTER::native_axis_add { \
    id 42 \
    name stream_out_V_strb_V \
    reset_level 1 \
    sync_rst true \
    corename {stream_out} \
    metadata {  } \
    op interface \
    ports { stream_out_TSTRB { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'stream_out_V_strb_V'"
}
}


# Native AXIS:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::native_axis_add] == "::AESL_LIB_XILADAPTER::native_axis_add"} {
eval "::AESL_LIB_XILADAPTER::native_axis_add { \
    id 43 \
    name stream_out_V_user_V \
    reset_level 1 \
    sync_rst true \
    corename {stream_out} \
    metadata {  } \
    op interface \
    ports { stream_out_TUSER { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'stream_out_V_user_V'"
}
}


# Native AXIS:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::native_axis_add] == "::AESL_LIB_XILADAPTER::native_axis_add"} {
eval "::AESL_LIB_XILADAPTER::native_axis_add { \
    id 44 \
    name stream_out_V_last_V \
    reset_level 1 \
    sync_rst true \
    corename {stream_out} \
    metadata {  } \
    op interface \
    ports { stream_out_TLAST { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'stream_out_V_last_V'"
}
}


# Native AXIS:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::native_axis_add] == "::AESL_LIB_XILADAPTER::native_axis_add"} {
eval "::AESL_LIB_XILADAPTER::native_axis_add { \
    id 45 \
    name stream_out_V_id_V \
    reset_level 1 \
    sync_rst true \
    corename {stream_out} \
    metadata {  } \
    op interface \
    ports { stream_out_TID { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'stream_out_V_id_V'"
}
}


# Native AXIS:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::native_axis_add] == "::AESL_LIB_XILADAPTER::native_axis_add"} {
eval "::AESL_LIB_XILADAPTER::native_axis_add { \
    id 46 \
    name stream_out_V_dest_V \
    reset_level 1 \
    sync_rst true \
    corename {stream_out} \
    metadata {  } \
    op interface \
    ports { stream_out_TVALID { O 1 bit } stream_out_TDEST { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'stream_out_V_dest_V'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 47 \
    name linebuffer \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename linebuffer \
    op interface \
    ports { linebuffer_address0 { O 8 vector } linebuffer_ce0 { O 1 bit } linebuffer_q0 { I 8 vector } linebuffer_address1 { O 8 vector } linebuffer_ce1 { O 1 bit } linebuffer_q1 { I 8 vector } linebuffer_address2 { O 8 vector } linebuffer_ce2 { O 1 bit } linebuffer_q2 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'linebuffer'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 48 \
    name linebuffer_1 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename linebuffer_1 \
    op interface \
    ports { linebuffer_1_address0 { O 8 vector } linebuffer_1_ce0 { O 1 bit } linebuffer_1_q0 { I 8 vector } linebuffer_1_address1 { O 8 vector } linebuffer_1_ce1 { O 1 bit } linebuffer_1_q1 { I 8 vector } linebuffer_1_address2 { O 8 vector } linebuffer_1_ce2 { O 1 bit } linebuffer_1_q2 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'linebuffer_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 49 \
    name linebuffer_2 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename linebuffer_2 \
    op interface \
    ports { linebuffer_2_address0 { O 8 vector } linebuffer_2_ce0 { O 1 bit } linebuffer_2_q0 { I 8 vector } linebuffer_2_address1 { O 8 vector } linebuffer_2_ce1 { O 1 bit } linebuffer_2_q1 { I 8 vector } linebuffer_2_address2 { O 8 vector } linebuffer_2_ce2 { O 1 bit } linebuffer_2_q2 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'linebuffer_2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 50 \
    name linebuffer_3 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename linebuffer_3 \
    op interface \
    ports { linebuffer_3_address0 { O 8 vector } linebuffer_3_ce0 { O 1 bit } linebuffer_3_q0 { I 8 vector } linebuffer_3_address1 { O 8 vector } linebuffer_3_ce1 { O 1 bit } linebuffer_3_q1 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'linebuffer_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 51 \
    name linebuffer_4 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename linebuffer_4 \
    op interface \
    ports { linebuffer_4_address0 { O 8 vector } linebuffer_4_ce0 { O 1 bit } linebuffer_4_q0 { I 8 vector } linebuffer_4_address1 { O 8 vector } linebuffer_4_ce1 { O 1 bit } linebuffer_4_q1 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'linebuffer_4'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 52 \
    name linebuffer_5 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename linebuffer_5 \
    op interface \
    ports { linebuffer_5_address0 { O 8 vector } linebuffer_5_ce0 { O 1 bit } linebuffer_5_q0 { I 8 vector } linebuffer_5_address1 { O 8 vector } linebuffer_5_ce1 { O 1 bit } linebuffer_5_q1 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'linebuffer_5'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 53 \
    name linebuffer_6 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename linebuffer_6 \
    op interface \
    ports { linebuffer_6_address0 { O 8 vector } linebuffer_6_ce0 { O 1 bit } linebuffer_6_q0 { I 8 vector } linebuffer_6_address1 { O 8 vector } linebuffer_6_ce1 { O 1 bit } linebuffer_6_q1 { I 8 vector } linebuffer_6_address2 { O 8 vector } linebuffer_6_ce2 { O 1 bit } linebuffer_6_q2 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'linebuffer_6'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 54 \
    name linebuffer_7 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename linebuffer_7 \
    op interface \
    ports { linebuffer_7_address0 { O 8 vector } linebuffer_7_ce0 { O 1 bit } linebuffer_7_q0 { I 8 vector } linebuffer_7_address1 { O 8 vector } linebuffer_7_ce1 { O 1 bit } linebuffer_7_q1 { I 8 vector } linebuffer_7_address2 { O 8 vector } linebuffer_7_ce2 { O 1 bit } linebuffer_7_q2 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'linebuffer_7'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 55 \
    name linebuffer_8 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename linebuffer_8 \
    op interface \
    ports { linebuffer_8_address0 { O 8 vector } linebuffer_8_ce0 { O 1 bit } linebuffer_8_q0 { I 8 vector } linebuffer_8_address1 { O 8 vector } linebuffer_8_ce1 { O 1 bit } linebuffer_8_q1 { I 8 vector } linebuffer_8_address2 { O 8 vector } linebuffer_8_ce2 { O 1 bit } linebuffer_8_q2 { I 8 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'linebuffer_8'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


# flow_control definition:
set InstName sobel_flow_control_loop_pipe_sequential_init_U
set CompName sobel_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix sobel_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


