set moduleName sobel_Pipeline_4
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type loop_auto_rewind
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 10
set C_modelName {sobel_Pipeline_4}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict linebuffer_5 { MEM_WIDTH 8 MEM_SIZE 171 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict linebuffer_4 { MEM_WIDTH 8 MEM_SIZE 171 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict linebuffer_3 { MEM_WIDTH 8 MEM_SIZE 171 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict linebuffer_2 { MEM_WIDTH 8 MEM_SIZE 171 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict linebuffer_1 { MEM_WIDTH 8 MEM_SIZE 171 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict linebuffer { MEM_WIDTH 8 MEM_SIZE 171 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ linebuffer_5 int 8 regular {array 171 { 1 3 } 1 1 }  }
	{ linebuffer_4 int 8 regular {array 171 { 1 3 } 1 1 }  }
	{ linebuffer_3 int 8 regular {array 171 { 1 3 } 1 1 }  }
	{ linebuffer_2 int 8 regular {array 171 { 0 3 } 0 1 }  }
	{ linebuffer_1 int 8 regular {array 171 { 0 3 } 0 1 }  }
	{ linebuffer int 8 regular {array 171 { 0 3 } 0 1 }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "linebuffer_5", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_4", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_3", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_2", "interface" : "memory", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "linebuffer_1", "interface" : "memory", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "linebuffer", "interface" : "memory", "bitwidth" : 8, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 27
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ linebuffer_5_address0 sc_out sc_lv 8 signal 0 } 
	{ linebuffer_5_ce0 sc_out sc_logic 1 signal 0 } 
	{ linebuffer_5_q0 sc_in sc_lv 8 signal 0 } 
	{ linebuffer_4_address0 sc_out sc_lv 8 signal 1 } 
	{ linebuffer_4_ce0 sc_out sc_logic 1 signal 1 } 
	{ linebuffer_4_q0 sc_in sc_lv 8 signal 1 } 
	{ linebuffer_3_address0 sc_out sc_lv 8 signal 2 } 
	{ linebuffer_3_ce0 sc_out sc_logic 1 signal 2 } 
	{ linebuffer_3_q0 sc_in sc_lv 8 signal 2 } 
	{ linebuffer_2_address0 sc_out sc_lv 8 signal 3 } 
	{ linebuffer_2_ce0 sc_out sc_logic 1 signal 3 } 
	{ linebuffer_2_we0 sc_out sc_logic 1 signal 3 } 
	{ linebuffer_2_d0 sc_out sc_lv 8 signal 3 } 
	{ linebuffer_1_address0 sc_out sc_lv 8 signal 4 } 
	{ linebuffer_1_ce0 sc_out sc_logic 1 signal 4 } 
	{ linebuffer_1_we0 sc_out sc_logic 1 signal 4 } 
	{ linebuffer_1_d0 sc_out sc_lv 8 signal 4 } 
	{ linebuffer_address0 sc_out sc_lv 8 signal 5 } 
	{ linebuffer_ce0 sc_out sc_logic 1 signal 5 } 
	{ linebuffer_we0 sc_out sc_logic 1 signal 5 } 
	{ linebuffer_d0 sc_out sc_lv 8 signal 5 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "linebuffer_5_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_5", "role": "address0" }} , 
 	{ "name": "linebuffer_5_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_5", "role": "ce0" }} , 
 	{ "name": "linebuffer_5_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_5", "role": "q0" }} , 
 	{ "name": "linebuffer_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_4", "role": "address0" }} , 
 	{ "name": "linebuffer_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_4", "role": "ce0" }} , 
 	{ "name": "linebuffer_4_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_4", "role": "q0" }} , 
 	{ "name": "linebuffer_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_3", "role": "address0" }} , 
 	{ "name": "linebuffer_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_3", "role": "ce0" }} , 
 	{ "name": "linebuffer_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_3", "role": "q0" }} , 
 	{ "name": "linebuffer_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "address0" }} , 
 	{ "name": "linebuffer_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "ce0" }} , 
 	{ "name": "linebuffer_2_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "we0" }} , 
 	{ "name": "linebuffer_2_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "d0" }} , 
 	{ "name": "linebuffer_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "address0" }} , 
 	{ "name": "linebuffer_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "ce0" }} , 
 	{ "name": "linebuffer_1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "we0" }} , 
 	{ "name": "linebuffer_1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "d0" }} , 
 	{ "name": "linebuffer_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer", "role": "address0" }} , 
 	{ "name": "linebuffer_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer", "role": "ce0" }} , 
 	{ "name": "linebuffer_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer", "role": "we0" }} , 
 	{ "name": "linebuffer_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer", "role": "d0" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3"],
		"CDFG" : "sobel_Pipeline_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "515", "EstimateLatencyMax" : "515",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "linebuffer_5", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_4", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_3", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_2", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "linebuffer_1", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "linebuffer", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "Loop 1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_9ns_11ns_19_1_1_U46", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_8_1_1_U47", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	sobel_Pipeline_4 {
		linebuffer_5 {Type I LastRead 1 FirstWrite -1}
		linebuffer_4 {Type I LastRead 1 FirstWrite -1}
		linebuffer_3 {Type I LastRead 1 FirstWrite -1}
		linebuffer_2 {Type O LastRead -1 FirstWrite 2}
		linebuffer_1 {Type O LastRead -1 FirstWrite 2}
		linebuffer {Type O LastRead -1 FirstWrite 2}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "515", "Max" : "515"}
	, {"Name" : "Interval", "Min" : "515", "Max" : "515"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	linebuffer_5 { ap_memory {  { linebuffer_5_address0 mem_address 1 8 }  { linebuffer_5_ce0 mem_ce 1 1 }  { linebuffer_5_q0 mem_dout 0 8 } } }
	linebuffer_4 { ap_memory {  { linebuffer_4_address0 mem_address 1 8 }  { linebuffer_4_ce0 mem_ce 1 1 }  { linebuffer_4_q0 mem_dout 0 8 } } }
	linebuffer_3 { ap_memory {  { linebuffer_3_address0 mem_address 1 8 }  { linebuffer_3_ce0 mem_ce 1 1 }  { linebuffer_3_q0 mem_dout 0 8 } } }
	linebuffer_2 { ap_memory {  { linebuffer_2_address0 mem_address 1 8 }  { linebuffer_2_ce0 mem_ce 1 1 }  { linebuffer_2_we0 mem_we 1 1 }  { linebuffer_2_d0 mem_din 1 8 } } }
	linebuffer_1 { ap_memory {  { linebuffer_1_address0 mem_address 1 8 }  { linebuffer_1_ce0 mem_ce 1 1 }  { linebuffer_1_we0 mem_we 1 1 }  { linebuffer_1_d0 mem_din 1 8 } } }
	linebuffer { ap_memory {  { linebuffer_address0 mem_address 1 8 }  { linebuffer_ce0 mem_ce 1 1 }  { linebuffer_we0 mem_we 1 1 }  { linebuffer_d0 mem_din 1 8 } } }
}
