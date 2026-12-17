set moduleName sobel_Pipeline_VITIS_LOOP_83_5
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set C_modelName {sobel_Pipeline_VITIS_LOOP_83_5}
set C_modelType { void 0 }
set C_modelArgList {
	{ stream_out_V_data_V int 8 regular {axi_s 1 volatile  { stream_out Data } }  }
	{ stream_out_V_keep_V int 1 regular {axi_s 1 volatile  { stream_out Keep } }  }
	{ stream_out_V_strb_V int 1 regular {axi_s 1 volatile  { stream_out Strb } }  }
	{ stream_out_V_user_V int 1 regular {axi_s 1 volatile  { stream_out User } }  }
	{ stream_out_V_last_V int 1 regular {axi_s 1 volatile  { stream_out Last } }  }
	{ stream_out_V_id_V int 1 regular {axi_s 1 volatile  { stream_out ID } }  }
	{ stream_out_V_dest_V int 1 regular {axi_s 1 volatile  { stream_out Dest } }  }
	{ linebuffer int 8 regular {array 171 { 1 1 1 3 3 3 3 3 3 3 3 3 3 3 3 3 3 } 1 1 }  }
	{ linebuffer_1 int 8 regular {array 171 { 1 1 1 3 3 3 3 3 3 3 3 3 3 3 3 3 3 } 1 1 }  }
	{ linebuffer_2 int 8 regular {array 171 { 1 1 1 3 3 3 3 3 3 3 3 3 3 3 3 3 3 } 1 1 }  }
	{ linebuffer_3 int 8 regular {array 171 { 1 1 } 1 1 }  }
	{ linebuffer_4 int 8 regular {array 171 { 1 1 } 1 1 }  }
	{ linebuffer_5 int 8 regular {array 171 { 1 1 } 1 1 }  }
	{ linebuffer_6 int 8 regular {array 171 { 1 1 1 3 3 3 3 3 3 3 3 3 3 3 3 3 3 } 1 1 }  }
	{ linebuffer_7 int 8 regular {array 171 { 1 1 1 3 3 3 3 3 3 3 3 3 3 3 3 3 3 } 1 1 }  }
	{ linebuffer_8 int 8 regular {array 171 { 1 1 1 3 3 3 3 3 3 3 3 3 3 3 3 3 3 } 1 1 }  }
}
set C_modelArgMapList {[ 
	{ "Name" : "stream_out_V_data_V", "interface" : "axis", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "stream_out_V_keep_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "stream_out_V_strb_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "stream_out_V_user_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "stream_out_V_last_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "stream_out_V_id_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "stream_out_V_dest_V", "interface" : "axis", "bitwidth" : 1, "direction" : "WRITEONLY"} , 
 	{ "Name" : "linebuffer", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_1", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_2", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_3", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_4", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_5", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_6", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_7", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_8", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 87
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ stream_out_TREADY sc_in sc_logic 1 outacc 0 } 
	{ stream_out_TDATA sc_out sc_lv 8 signal 0 } 
	{ stream_out_TVALID sc_out sc_logic 1 outvld 6 } 
	{ stream_out_TKEEP sc_out sc_lv 1 signal 1 } 
	{ stream_out_TSTRB sc_out sc_lv 1 signal 2 } 
	{ stream_out_TUSER sc_out sc_lv 1 signal 3 } 
	{ stream_out_TLAST sc_out sc_lv 1 signal 4 } 
	{ stream_out_TID sc_out sc_lv 1 signal 5 } 
	{ stream_out_TDEST sc_out sc_lv 1 signal 6 } 
	{ linebuffer_address0 sc_out sc_lv 8 signal 7 } 
	{ linebuffer_ce0 sc_out sc_logic 1 signal 7 } 
	{ linebuffer_q0 sc_in sc_lv 8 signal 7 } 
	{ linebuffer_address1 sc_out sc_lv 8 signal 7 } 
	{ linebuffer_ce1 sc_out sc_logic 1 signal 7 } 
	{ linebuffer_q1 sc_in sc_lv 8 signal 7 } 
	{ linebuffer_address2 sc_out sc_lv 8 signal 7 } 
	{ linebuffer_ce2 sc_out sc_logic 1 signal 7 } 
	{ linebuffer_q2 sc_in sc_lv 8 signal 7 } 
	{ linebuffer_1_address0 sc_out sc_lv 8 signal 8 } 
	{ linebuffer_1_ce0 sc_out sc_logic 1 signal 8 } 
	{ linebuffer_1_q0 sc_in sc_lv 8 signal 8 } 
	{ linebuffer_1_address1 sc_out sc_lv 8 signal 8 } 
	{ linebuffer_1_ce1 sc_out sc_logic 1 signal 8 } 
	{ linebuffer_1_q1 sc_in sc_lv 8 signal 8 } 
	{ linebuffer_1_address2 sc_out sc_lv 8 signal 8 } 
	{ linebuffer_1_ce2 sc_out sc_logic 1 signal 8 } 
	{ linebuffer_1_q2 sc_in sc_lv 8 signal 8 } 
	{ linebuffer_2_address0 sc_out sc_lv 8 signal 9 } 
	{ linebuffer_2_ce0 sc_out sc_logic 1 signal 9 } 
	{ linebuffer_2_q0 sc_in sc_lv 8 signal 9 } 
	{ linebuffer_2_address1 sc_out sc_lv 8 signal 9 } 
	{ linebuffer_2_ce1 sc_out sc_logic 1 signal 9 } 
	{ linebuffer_2_q1 sc_in sc_lv 8 signal 9 } 
	{ linebuffer_2_address2 sc_out sc_lv 8 signal 9 } 
	{ linebuffer_2_ce2 sc_out sc_logic 1 signal 9 } 
	{ linebuffer_2_q2 sc_in sc_lv 8 signal 9 } 
	{ linebuffer_3_address0 sc_out sc_lv 8 signal 10 } 
	{ linebuffer_3_ce0 sc_out sc_logic 1 signal 10 } 
	{ linebuffer_3_q0 sc_in sc_lv 8 signal 10 } 
	{ linebuffer_3_address1 sc_out sc_lv 8 signal 10 } 
	{ linebuffer_3_ce1 sc_out sc_logic 1 signal 10 } 
	{ linebuffer_3_q1 sc_in sc_lv 8 signal 10 } 
	{ linebuffer_4_address0 sc_out sc_lv 8 signal 11 } 
	{ linebuffer_4_ce0 sc_out sc_logic 1 signal 11 } 
	{ linebuffer_4_q0 sc_in sc_lv 8 signal 11 } 
	{ linebuffer_4_address1 sc_out sc_lv 8 signal 11 } 
	{ linebuffer_4_ce1 sc_out sc_logic 1 signal 11 } 
	{ linebuffer_4_q1 sc_in sc_lv 8 signal 11 } 
	{ linebuffer_5_address0 sc_out sc_lv 8 signal 12 } 
	{ linebuffer_5_ce0 sc_out sc_logic 1 signal 12 } 
	{ linebuffer_5_q0 sc_in sc_lv 8 signal 12 } 
	{ linebuffer_5_address1 sc_out sc_lv 8 signal 12 } 
	{ linebuffer_5_ce1 sc_out sc_logic 1 signal 12 } 
	{ linebuffer_5_q1 sc_in sc_lv 8 signal 12 } 
	{ linebuffer_6_address0 sc_out sc_lv 8 signal 13 } 
	{ linebuffer_6_ce0 sc_out sc_logic 1 signal 13 } 
	{ linebuffer_6_q0 sc_in sc_lv 8 signal 13 } 
	{ linebuffer_6_address1 sc_out sc_lv 8 signal 13 } 
	{ linebuffer_6_ce1 sc_out sc_logic 1 signal 13 } 
	{ linebuffer_6_q1 sc_in sc_lv 8 signal 13 } 
	{ linebuffer_6_address2 sc_out sc_lv 8 signal 13 } 
	{ linebuffer_6_ce2 sc_out sc_logic 1 signal 13 } 
	{ linebuffer_6_q2 sc_in sc_lv 8 signal 13 } 
	{ linebuffer_7_address0 sc_out sc_lv 8 signal 14 } 
	{ linebuffer_7_ce0 sc_out sc_logic 1 signal 14 } 
	{ linebuffer_7_q0 sc_in sc_lv 8 signal 14 } 
	{ linebuffer_7_address1 sc_out sc_lv 8 signal 14 } 
	{ linebuffer_7_ce1 sc_out sc_logic 1 signal 14 } 
	{ linebuffer_7_q1 sc_in sc_lv 8 signal 14 } 
	{ linebuffer_7_address2 sc_out sc_lv 8 signal 14 } 
	{ linebuffer_7_ce2 sc_out sc_logic 1 signal 14 } 
	{ linebuffer_7_q2 sc_in sc_lv 8 signal 14 } 
	{ linebuffer_8_address0 sc_out sc_lv 8 signal 15 } 
	{ linebuffer_8_ce0 sc_out sc_logic 1 signal 15 } 
	{ linebuffer_8_q0 sc_in sc_lv 8 signal 15 } 
	{ linebuffer_8_address1 sc_out sc_lv 8 signal 15 } 
	{ linebuffer_8_ce1 sc_out sc_logic 1 signal 15 } 
	{ linebuffer_8_q1 sc_in sc_lv 8 signal 15 } 
	{ linebuffer_8_address2 sc_out sc_lv 8 signal 15 } 
	{ linebuffer_8_ce2 sc_out sc_logic 1 signal 15 } 
	{ linebuffer_8_q2 sc_in sc_lv 8 signal 15 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "stream_out_TREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "outacc", "bundle":{"name": "stream_out_V_data_V", "role": "default" }} , 
 	{ "name": "stream_out_TDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "stream_out_V_data_V", "role": "default" }} , 
 	{ "name": "stream_out_TVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "stream_out_V_dest_V", "role": "default" }} , 
 	{ "name": "stream_out_TKEEP", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "stream_out_V_keep_V", "role": "default" }} , 
 	{ "name": "stream_out_TSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "stream_out_V_strb_V", "role": "default" }} , 
 	{ "name": "stream_out_TUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "stream_out_V_user_V", "role": "default" }} , 
 	{ "name": "stream_out_TLAST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "stream_out_V_last_V", "role": "default" }} , 
 	{ "name": "stream_out_TID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "stream_out_V_id_V", "role": "default" }} , 
 	{ "name": "stream_out_TDEST", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "stream_out_V_dest_V", "role": "default" }} , 
 	{ "name": "linebuffer_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer", "role": "address0" }} , 
 	{ "name": "linebuffer_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer", "role": "ce0" }} , 
 	{ "name": "linebuffer_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer", "role": "q0" }} , 
 	{ "name": "linebuffer_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer", "role": "address1" }} , 
 	{ "name": "linebuffer_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer", "role": "ce1" }} , 
 	{ "name": "linebuffer_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer", "role": "q1" }} , 
 	{ "name": "linebuffer_address2", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer", "role": "address2" }} , 
 	{ "name": "linebuffer_ce2", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer", "role": "ce2" }} , 
 	{ "name": "linebuffer_q2", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer", "role": "q2" }} , 
 	{ "name": "linebuffer_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "address0" }} , 
 	{ "name": "linebuffer_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "ce0" }} , 
 	{ "name": "linebuffer_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "q0" }} , 
 	{ "name": "linebuffer_1_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "address1" }} , 
 	{ "name": "linebuffer_1_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "ce1" }} , 
 	{ "name": "linebuffer_1_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "q1" }} , 
 	{ "name": "linebuffer_1_address2", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "address2" }} , 
 	{ "name": "linebuffer_1_ce2", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "ce2" }} , 
 	{ "name": "linebuffer_1_q2", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "q2" }} , 
 	{ "name": "linebuffer_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "address0" }} , 
 	{ "name": "linebuffer_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "ce0" }} , 
 	{ "name": "linebuffer_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "q0" }} , 
 	{ "name": "linebuffer_2_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "address1" }} , 
 	{ "name": "linebuffer_2_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "ce1" }} , 
 	{ "name": "linebuffer_2_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "q1" }} , 
 	{ "name": "linebuffer_2_address2", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "address2" }} , 
 	{ "name": "linebuffer_2_ce2", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "ce2" }} , 
 	{ "name": "linebuffer_2_q2", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "q2" }} , 
 	{ "name": "linebuffer_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_3", "role": "address0" }} , 
 	{ "name": "linebuffer_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_3", "role": "ce0" }} , 
 	{ "name": "linebuffer_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_3", "role": "q0" }} , 
 	{ "name": "linebuffer_3_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_3", "role": "address1" }} , 
 	{ "name": "linebuffer_3_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_3", "role": "ce1" }} , 
 	{ "name": "linebuffer_3_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_3", "role": "q1" }} , 
 	{ "name": "linebuffer_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_4", "role": "address0" }} , 
 	{ "name": "linebuffer_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_4", "role": "ce0" }} , 
 	{ "name": "linebuffer_4_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_4", "role": "q0" }} , 
 	{ "name": "linebuffer_4_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_4", "role": "address1" }} , 
 	{ "name": "linebuffer_4_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_4", "role": "ce1" }} , 
 	{ "name": "linebuffer_4_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_4", "role": "q1" }} , 
 	{ "name": "linebuffer_5_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_5", "role": "address0" }} , 
 	{ "name": "linebuffer_5_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_5", "role": "ce0" }} , 
 	{ "name": "linebuffer_5_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_5", "role": "q0" }} , 
 	{ "name": "linebuffer_5_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_5", "role": "address1" }} , 
 	{ "name": "linebuffer_5_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_5", "role": "ce1" }} , 
 	{ "name": "linebuffer_5_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_5", "role": "q1" }} , 
 	{ "name": "linebuffer_6_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_6", "role": "address0" }} , 
 	{ "name": "linebuffer_6_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_6", "role": "ce0" }} , 
 	{ "name": "linebuffer_6_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_6", "role": "q0" }} , 
 	{ "name": "linebuffer_6_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_6", "role": "address1" }} , 
 	{ "name": "linebuffer_6_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_6", "role": "ce1" }} , 
 	{ "name": "linebuffer_6_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_6", "role": "q1" }} , 
 	{ "name": "linebuffer_6_address2", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_6", "role": "address2" }} , 
 	{ "name": "linebuffer_6_ce2", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_6", "role": "ce2" }} , 
 	{ "name": "linebuffer_6_q2", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_6", "role": "q2" }} , 
 	{ "name": "linebuffer_7_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_7", "role": "address0" }} , 
 	{ "name": "linebuffer_7_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_7", "role": "ce0" }} , 
 	{ "name": "linebuffer_7_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_7", "role": "q0" }} , 
 	{ "name": "linebuffer_7_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_7", "role": "address1" }} , 
 	{ "name": "linebuffer_7_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_7", "role": "ce1" }} , 
 	{ "name": "linebuffer_7_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_7", "role": "q1" }} , 
 	{ "name": "linebuffer_7_address2", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_7", "role": "address2" }} , 
 	{ "name": "linebuffer_7_ce2", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_7", "role": "ce2" }} , 
 	{ "name": "linebuffer_7_q2", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_7", "role": "q2" }} , 
 	{ "name": "linebuffer_8_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_8", "role": "address0" }} , 
 	{ "name": "linebuffer_8_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_8", "role": "ce0" }} , 
 	{ "name": "linebuffer_8_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_8", "role": "q0" }} , 
 	{ "name": "linebuffer_8_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_8", "role": "address1" }} , 
 	{ "name": "linebuffer_8_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_8", "role": "ce1" }} , 
 	{ "name": "linebuffer_8_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_8", "role": "q1" }} , 
 	{ "name": "linebuffer_8_address2", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_8", "role": "address2" }} , 
 	{ "name": "linebuffer_8_ce2", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_8", "role": "ce2" }} , 
 	{ "name": "linebuffer_8_q2", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_8", "role": "q2" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11"],
		"CDFG" : "sobel_Pipeline_VITIS_LOOP_83_5",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "523", "EstimateLatencyMax" : "523",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "stream_out_V_data_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "stream_out",
				"BlockSignal" : [
					{"Name" : "stream_out_TDATA_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "stream_out_V_keep_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "stream_out"},
			{"Name" : "stream_out_V_strb_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "stream_out"},
			{"Name" : "stream_out_V_user_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "stream_out"},
			{"Name" : "stream_out_V_last_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "stream_out"},
			{"Name" : "stream_out_V_id_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "stream_out"},
			{"Name" : "stream_out_V_dest_V", "Type" : "Axis", "Direction" : "O", "BaseName" : "stream_out"},
			{"Name" : "linebuffer", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_4", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_5", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_6", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_7", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_8", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_83_5", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter10", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter10", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_64ns_66ns_129_5_1_U28", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mux_32_8_1_1_U29", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mux_32_8_1_1_U30", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mux_32_8_1_1_U31", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mux_32_8_1_1_U32", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mux_32_8_1_1_U33", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mux_32_8_1_1_U34", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mux_32_8_1_1_U35", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mux_32_8_1_1_U36", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_mul_10ns_11ns_21_4_1_U37", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	sobel_Pipeline_VITIS_LOOP_83_5 {
		stream_out_V_data_V {Type O LastRead -1 FirstWrite 10}
		stream_out_V_keep_V {Type O LastRead -1 FirstWrite 10}
		stream_out_V_strb_V {Type O LastRead -1 FirstWrite 10}
		stream_out_V_user_V {Type O LastRead -1 FirstWrite 10}
		stream_out_V_last_V {Type O LastRead -1 FirstWrite 10}
		stream_out_V_id_V {Type O LastRead -1 FirstWrite 10}
		stream_out_V_dest_V {Type O LastRead -1 FirstWrite 10}
		linebuffer {Type I LastRead 6 FirstWrite -1}
		linebuffer_1 {Type I LastRead 6 FirstWrite -1}
		linebuffer_2 {Type I LastRead 6 FirstWrite -1}
		linebuffer_3 {Type I LastRead 8 FirstWrite -1}
		linebuffer_4 {Type I LastRead 8 FirstWrite -1}
		linebuffer_5 {Type I LastRead 8 FirstWrite -1}
		linebuffer_6 {Type I LastRead 6 FirstWrite -1}
		linebuffer_7 {Type I LastRead 6 FirstWrite -1}
		linebuffer_8 {Type I LastRead 6 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "523", "Max" : "523"}
	, {"Name" : "Interval", "Min" : "523", "Max" : "523"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	stream_out_V_data_V { axis {  { stream_out_TREADY out_acc 0 1 }  { stream_out_TDATA out_data 1 8 } } }
	stream_out_V_keep_V { axis {  { stream_out_TKEEP out_data 1 1 } } }
	stream_out_V_strb_V { axis {  { stream_out_TSTRB out_data 1 1 } } }
	stream_out_V_user_V { axis {  { stream_out_TUSER out_data 1 1 } } }
	stream_out_V_last_V { axis {  { stream_out_TLAST out_data 1 1 } } }
	stream_out_V_id_V { axis {  { stream_out_TID out_data 1 1 } } }
	stream_out_V_dest_V { axis {  { stream_out_TVALID out_vld 1 1 }  { stream_out_TDEST out_data 1 1 } } }
	linebuffer { ap_memory {  { linebuffer_address0 mem_address 1 8 }  { linebuffer_ce0 mem_ce 1 1 }  { linebuffer_q0 in_data 0 8 }  { linebuffer_address1 MemPortADDR2 1 8 }  { linebuffer_ce1 MemPortCE2 1 1 }  { linebuffer_q1 in_data 0 8 }  { linebuffer_address2 MemPortADDR2 1 8 }  { linebuffer_ce2 MemPortCE2 1 1 }  { linebuffer_q2 in_data 0 8 } } }
	linebuffer_1 { ap_memory {  { linebuffer_1_address0 mem_address 1 8 }  { linebuffer_1_ce0 mem_ce 1 1 }  { linebuffer_1_q0 in_data 0 8 }  { linebuffer_1_address1 MemPortADDR2 1 8 }  { linebuffer_1_ce1 MemPortCE2 1 1 }  { linebuffer_1_q1 in_data 0 8 }  { linebuffer_1_address2 MemPortADDR2 1 8 }  { linebuffer_1_ce2 MemPortCE2 1 1 }  { linebuffer_1_q2 in_data 0 8 } } }
	linebuffer_2 { ap_memory {  { linebuffer_2_address0 mem_address 1 8 }  { linebuffer_2_ce0 mem_ce 1 1 }  { linebuffer_2_q0 in_data 0 8 }  { linebuffer_2_address1 MemPortADDR2 1 8 }  { linebuffer_2_ce1 MemPortCE2 1 1 }  { linebuffer_2_q1 in_data 0 8 }  { linebuffer_2_address2 MemPortADDR2 1 8 }  { linebuffer_2_ce2 MemPortCE2 1 1 }  { linebuffer_2_q2 in_data 0 8 } } }
	linebuffer_3 { ap_memory {  { linebuffer_3_address0 mem_address 1 8 }  { linebuffer_3_ce0 mem_ce 1 1 }  { linebuffer_3_q0 in_data 0 8 }  { linebuffer_3_address1 MemPortADDR2 1 8 }  { linebuffer_3_ce1 MemPortCE2 1 1 }  { linebuffer_3_q1 in_data 0 8 } } }
	linebuffer_4 { ap_memory {  { linebuffer_4_address0 mem_address 1 8 }  { linebuffer_4_ce0 mem_ce 1 1 }  { linebuffer_4_q0 in_data 0 8 }  { linebuffer_4_address1 MemPortADDR2 1 8 }  { linebuffer_4_ce1 MemPortCE2 1 1 }  { linebuffer_4_q1 in_data 0 8 } } }
	linebuffer_5 { ap_memory {  { linebuffer_5_address0 mem_address 1 8 }  { linebuffer_5_ce0 mem_ce 1 1 }  { linebuffer_5_q0 in_data 0 8 }  { linebuffer_5_address1 MemPortADDR2 1 8 }  { linebuffer_5_ce1 MemPortCE2 1 1 }  { linebuffer_5_q1 in_data 0 8 } } }
	linebuffer_6 { ap_memory {  { linebuffer_6_address0 mem_address 1 8 }  { linebuffer_6_ce0 mem_ce 1 1 }  { linebuffer_6_q0 in_data 0 8 }  { linebuffer_6_address1 MemPortADDR2 1 8 }  { linebuffer_6_ce1 MemPortCE2 1 1 }  { linebuffer_6_q1 in_data 0 8 }  { linebuffer_6_address2 MemPortADDR2 1 8 }  { linebuffer_6_ce2 MemPortCE2 1 1 }  { linebuffer_6_q2 in_data 0 8 } } }
	linebuffer_7 { ap_memory {  { linebuffer_7_address0 mem_address 1 8 }  { linebuffer_7_ce0 mem_ce 1 1 }  { linebuffer_7_q0 in_data 0 8 }  { linebuffer_7_address1 MemPortADDR2 1 8 }  { linebuffer_7_ce1 MemPortCE2 1 1 }  { linebuffer_7_q1 in_data 0 8 }  { linebuffer_7_address2 MemPortADDR2 1 8 }  { linebuffer_7_ce2 MemPortCE2 1 1 }  { linebuffer_7_q2 in_data 0 8 } } }
	linebuffer_8 { ap_memory {  { linebuffer_8_address0 mem_address 1 8 }  { linebuffer_8_ce0 mem_ce 1 1 }  { linebuffer_8_q0 in_data 0 8 }  { linebuffer_8_address1 MemPortADDR2 1 8 }  { linebuffer_8_ce1 MemPortCE2 1 1 }  { linebuffer_8_q1 in_data 0 8 }  { linebuffer_8_address2 MemPortADDR2 1 8 }  { linebuffer_8_ce2 MemPortCE2 1 1 }  { linebuffer_8_q2 in_data 0 8 } } }
}
