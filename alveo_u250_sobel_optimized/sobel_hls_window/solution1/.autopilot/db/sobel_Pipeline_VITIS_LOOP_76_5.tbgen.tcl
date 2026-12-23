set moduleName sobel_Pipeline_VITIS_LOOP_76_5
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
set cdfgNum 8
set C_modelName {sobel_Pipeline_VITIS_LOOP_76_5}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict linebuffer { MEM_WIDTH 8 MEM_SIZE 512 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict linebuffer_1 { MEM_WIDTH 8 MEM_SIZE 512 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict linebuffer_2 { MEM_WIDTH 8 MEM_SIZE 512 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ p_0_0_0441_lcssa40 int 8 regular  }
	{ p_0_0_0444_lcssa36 int 8 regular  }
	{ p_0_0_0447_lcssa32 int 8 regular  }
	{ gmem1 int 8 regular {axi_master 1}  }
	{ empty int 64 regular  }
	{ linebuffer int 8 regular {array 512 { 1 3 } 1 1 }  }
	{ linebuffer_1 int 8 regular {array 512 { 1 3 } 1 1 }  }
	{ linebuffer_2 int 8 regular {array 512 { 1 3 } 1 1 }  }
	{ bottom_1 int 2 regular  }
	{ middle int 2 regular  }
	{ top int 2 regular  }
	{ p_0_0_044228_out int 8 regular {pointer 1}  }
	{ p_0_0_044327_out int 8 regular {pointer 2}  }
	{ p_0_0_044526_out int 8 regular {pointer 1}  }
	{ p_0_0_044625_out int 8 regular {pointer 2}  }
	{ p_0_0_044824_out int 8 regular {pointer 1}  }
	{ p_0_0_044923_out int 8 regular {pointer 2}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "p_0_0_0441_lcssa40", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "p_0_0_0444_lcssa36", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "p_0_0_0447_lcssa32", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "gmem1", "interface" : "axi_master", "bitwidth" : 8, "direction" : "WRITEONLY", "bitSlice":[ {"cElement": [{"cName": "image_out","offset": { "type": "dynamic","port_name": "image_out","bundle": "control"},"direction": "WRITEONLY"}]}]} , 
 	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_1", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "linebuffer_2", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "bottom_1", "interface" : "wire", "bitwidth" : 2, "direction" : "READONLY"} , 
 	{ "Name" : "middle", "interface" : "wire", "bitwidth" : 2, "direction" : "READONLY"} , 
 	{ "Name" : "top", "interface" : "wire", "bitwidth" : 2, "direction" : "READONLY"} , 
 	{ "Name" : "p_0_0_044228_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_0_0_044327_out", "interface" : "wire", "bitwidth" : 8, "direction" : "READWRITE"} , 
 	{ "Name" : "p_0_0_044526_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_0_0_044625_out", "interface" : "wire", "bitwidth" : 8, "direction" : "READWRITE"} , 
 	{ "Name" : "p_0_0_044824_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_0_0_044923_out", "interface" : "wire", "bitwidth" : 8, "direction" : "READWRITE"} ]}
# RTL Port declarations: 
set portNum 83
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ m_axi_gmem1_0_AWVALID sc_out sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_AWREADY sc_in sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_AWADDR sc_out sc_lv 64 signal 3 } 
	{ m_axi_gmem1_0_AWID sc_out sc_lv 1 signal 3 } 
	{ m_axi_gmem1_0_AWLEN sc_out sc_lv 32 signal 3 } 
	{ m_axi_gmem1_0_AWSIZE sc_out sc_lv 3 signal 3 } 
	{ m_axi_gmem1_0_AWBURST sc_out sc_lv 2 signal 3 } 
	{ m_axi_gmem1_0_AWLOCK sc_out sc_lv 2 signal 3 } 
	{ m_axi_gmem1_0_AWCACHE sc_out sc_lv 4 signal 3 } 
	{ m_axi_gmem1_0_AWPROT sc_out sc_lv 3 signal 3 } 
	{ m_axi_gmem1_0_AWQOS sc_out sc_lv 4 signal 3 } 
	{ m_axi_gmem1_0_AWREGION sc_out sc_lv 4 signal 3 } 
	{ m_axi_gmem1_0_AWUSER sc_out sc_lv 1 signal 3 } 
	{ m_axi_gmem1_0_WVALID sc_out sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_WREADY sc_in sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_WDATA sc_out sc_lv 8 signal 3 } 
	{ m_axi_gmem1_0_WSTRB sc_out sc_lv 1 signal 3 } 
	{ m_axi_gmem1_0_WLAST sc_out sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_WID sc_out sc_lv 1 signal 3 } 
	{ m_axi_gmem1_0_WUSER sc_out sc_lv 1 signal 3 } 
	{ m_axi_gmem1_0_ARVALID sc_out sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_ARREADY sc_in sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_ARADDR sc_out sc_lv 64 signal 3 } 
	{ m_axi_gmem1_0_ARID sc_out sc_lv 1 signal 3 } 
	{ m_axi_gmem1_0_ARLEN sc_out sc_lv 32 signal 3 } 
	{ m_axi_gmem1_0_ARSIZE sc_out sc_lv 3 signal 3 } 
	{ m_axi_gmem1_0_ARBURST sc_out sc_lv 2 signal 3 } 
	{ m_axi_gmem1_0_ARLOCK sc_out sc_lv 2 signal 3 } 
	{ m_axi_gmem1_0_ARCACHE sc_out sc_lv 4 signal 3 } 
	{ m_axi_gmem1_0_ARPROT sc_out sc_lv 3 signal 3 } 
	{ m_axi_gmem1_0_ARQOS sc_out sc_lv 4 signal 3 } 
	{ m_axi_gmem1_0_ARREGION sc_out sc_lv 4 signal 3 } 
	{ m_axi_gmem1_0_ARUSER sc_out sc_lv 1 signal 3 } 
	{ m_axi_gmem1_0_RVALID sc_in sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_RREADY sc_out sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_RDATA sc_in sc_lv 8 signal 3 } 
	{ m_axi_gmem1_0_RLAST sc_in sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_RID sc_in sc_lv 1 signal 3 } 
	{ m_axi_gmem1_0_RFIFONUM sc_in sc_lv 11 signal 3 } 
	{ m_axi_gmem1_0_RUSER sc_in sc_lv 1 signal 3 } 
	{ m_axi_gmem1_0_RRESP sc_in sc_lv 2 signal 3 } 
	{ m_axi_gmem1_0_BVALID sc_in sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_BREADY sc_out sc_logic 1 signal 3 } 
	{ m_axi_gmem1_0_BRESP sc_in sc_lv 2 signal 3 } 
	{ m_axi_gmem1_0_BID sc_in sc_lv 1 signal 3 } 
	{ m_axi_gmem1_0_BUSER sc_in sc_lv 1 signal 3 } 
	{ p_0_0_0441_lcssa40 sc_in sc_lv 8 signal 0 } 
	{ p_0_0_0444_lcssa36 sc_in sc_lv 8 signal 1 } 
	{ p_0_0_0447_lcssa32 sc_in sc_lv 8 signal 2 } 
	{ empty sc_in sc_lv 64 signal 4 } 
	{ linebuffer_address0 sc_out sc_lv 9 signal 5 } 
	{ linebuffer_ce0 sc_out sc_logic 1 signal 5 } 
	{ linebuffer_q0 sc_in sc_lv 8 signal 5 } 
	{ linebuffer_1_address0 sc_out sc_lv 9 signal 6 } 
	{ linebuffer_1_ce0 sc_out sc_logic 1 signal 6 } 
	{ linebuffer_1_q0 sc_in sc_lv 8 signal 6 } 
	{ linebuffer_2_address0 sc_out sc_lv 9 signal 7 } 
	{ linebuffer_2_ce0 sc_out sc_logic 1 signal 7 } 
	{ linebuffer_2_q0 sc_in sc_lv 8 signal 7 } 
	{ bottom_1 sc_in sc_lv 2 signal 8 } 
	{ middle sc_in sc_lv 2 signal 9 } 
	{ top sc_in sc_lv 2 signal 10 } 
	{ p_0_0_044228_out sc_out sc_lv 8 signal 11 } 
	{ p_0_0_044228_out_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ p_0_0_044327_out_i sc_in sc_lv 8 signal 12 } 
	{ p_0_0_044327_out_o sc_out sc_lv 8 signal 12 } 
	{ p_0_0_044327_out_o_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ p_0_0_044526_out sc_out sc_lv 8 signal 13 } 
	{ p_0_0_044526_out_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ p_0_0_044625_out_i sc_in sc_lv 8 signal 14 } 
	{ p_0_0_044625_out_o sc_out sc_lv 8 signal 14 } 
	{ p_0_0_044625_out_o_ap_vld sc_out sc_logic 1 outvld 14 } 
	{ p_0_0_044824_out sc_out sc_lv 8 signal 15 } 
	{ p_0_0_044824_out_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ p_0_0_044923_out_i sc_in sc_lv 8 signal 16 } 
	{ p_0_0_044923_out_o sc_out sc_lv 8 signal 16 } 
	{ p_0_0_044923_out_o_ap_vld sc_out sc_logic 1 outvld 16 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "m_axi_gmem1_0_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWVALID" }} , 
 	{ "name": "m_axi_gmem1_0_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWREADY" }} , 
 	{ "name": "m_axi_gmem1_0_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWADDR" }} , 
 	{ "name": "m_axi_gmem1_0_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWID" }} , 
 	{ "name": "m_axi_gmem1_0_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWLEN" }} , 
 	{ "name": "m_axi_gmem1_0_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWSIZE" }} , 
 	{ "name": "m_axi_gmem1_0_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWBURST" }} , 
 	{ "name": "m_axi_gmem1_0_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWLOCK" }} , 
 	{ "name": "m_axi_gmem1_0_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWCACHE" }} , 
 	{ "name": "m_axi_gmem1_0_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWPROT" }} , 
 	{ "name": "m_axi_gmem1_0_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWQOS" }} , 
 	{ "name": "m_axi_gmem1_0_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWREGION" }} , 
 	{ "name": "m_axi_gmem1_0_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_AWUSER" }} , 
 	{ "name": "m_axi_gmem1_0_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_WVALID" }} , 
 	{ "name": "m_axi_gmem1_0_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_WREADY" }} , 
 	{ "name": "m_axi_gmem1_0_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem1", "role": "0_WDATA" }} , 
 	{ "name": "m_axi_gmem1_0_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_WSTRB" }} , 
 	{ "name": "m_axi_gmem1_0_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_WLAST" }} , 
 	{ "name": "m_axi_gmem1_0_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_WID" }} , 
 	{ "name": "m_axi_gmem1_0_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_WUSER" }} , 
 	{ "name": "m_axi_gmem1_0_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARVALID" }} , 
 	{ "name": "m_axi_gmem1_0_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARREADY" }} , 
 	{ "name": "m_axi_gmem1_0_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARADDR" }} , 
 	{ "name": "m_axi_gmem1_0_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARID" }} , 
 	{ "name": "m_axi_gmem1_0_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARLEN" }} , 
 	{ "name": "m_axi_gmem1_0_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARSIZE" }} , 
 	{ "name": "m_axi_gmem1_0_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARBURST" }} , 
 	{ "name": "m_axi_gmem1_0_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARLOCK" }} , 
 	{ "name": "m_axi_gmem1_0_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARCACHE" }} , 
 	{ "name": "m_axi_gmem1_0_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARPROT" }} , 
 	{ "name": "m_axi_gmem1_0_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARQOS" }} , 
 	{ "name": "m_axi_gmem1_0_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARREGION" }} , 
 	{ "name": "m_axi_gmem1_0_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_ARUSER" }} , 
 	{ "name": "m_axi_gmem1_0_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_RVALID" }} , 
 	{ "name": "m_axi_gmem1_0_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_RREADY" }} , 
 	{ "name": "m_axi_gmem1_0_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem1", "role": "0_RDATA" }} , 
 	{ "name": "m_axi_gmem1_0_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_RLAST" }} , 
 	{ "name": "m_axi_gmem1_0_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_RID" }} , 
 	{ "name": "m_axi_gmem1_0_RFIFONUM", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "gmem1", "role": "0_RFIFONUM" }} , 
 	{ "name": "m_axi_gmem1_0_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_RUSER" }} , 
 	{ "name": "m_axi_gmem1_0_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "0_RRESP" }} , 
 	{ "name": "m_axi_gmem1_0_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_BVALID" }} , 
 	{ "name": "m_axi_gmem1_0_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_BREADY" }} , 
 	{ "name": "m_axi_gmem1_0_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "0_BRESP" }} , 
 	{ "name": "m_axi_gmem1_0_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_BID" }} , 
 	{ "name": "m_axi_gmem1_0_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "0_BUSER" }} , 
 	{ "name": "p_0_0_0441_lcssa40", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_0441_lcssa40", "role": "default" }} , 
 	{ "name": "p_0_0_0444_lcssa36", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_0444_lcssa36", "role": "default" }} , 
 	{ "name": "p_0_0_0447_lcssa32", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_0447_lcssa32", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "empty", "role": "default" }} , 
 	{ "name": "linebuffer_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "linebuffer", "role": "address0" }} , 
 	{ "name": "linebuffer_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer", "role": "ce0" }} , 
 	{ "name": "linebuffer_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer", "role": "q0" }} , 
 	{ "name": "linebuffer_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "address0" }} , 
 	{ "name": "linebuffer_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "ce0" }} , 
 	{ "name": "linebuffer_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_1", "role": "q0" }} , 
 	{ "name": "linebuffer_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "address0" }} , 
 	{ "name": "linebuffer_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "ce0" }} , 
 	{ "name": "linebuffer_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "linebuffer_2", "role": "q0" }} , 
 	{ "name": "bottom_1", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "bottom_1", "role": "default" }} , 
 	{ "name": "middle", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "middle", "role": "default" }} , 
 	{ "name": "top", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "top", "role": "default" }} , 
 	{ "name": "p_0_0_044228_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_044228_out", "role": "default" }} , 
 	{ "name": "p_0_0_044228_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_0_044228_out", "role": "ap_vld" }} , 
 	{ "name": "p_0_0_044327_out_i", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_044327_out", "role": "i" }} , 
 	{ "name": "p_0_0_044327_out_o", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_044327_out", "role": "o" }} , 
 	{ "name": "p_0_0_044327_out_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_0_044327_out", "role": "o_ap_vld" }} , 
 	{ "name": "p_0_0_044526_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_044526_out", "role": "default" }} , 
 	{ "name": "p_0_0_044526_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_0_044526_out", "role": "ap_vld" }} , 
 	{ "name": "p_0_0_044625_out_i", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_044625_out", "role": "i" }} , 
 	{ "name": "p_0_0_044625_out_o", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_044625_out", "role": "o" }} , 
 	{ "name": "p_0_0_044625_out_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_0_044625_out", "role": "o_ap_vld" }} , 
 	{ "name": "p_0_0_044824_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_044824_out", "role": "default" }} , 
 	{ "name": "p_0_0_044824_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_0_044824_out", "role": "ap_vld" }} , 
 	{ "name": "p_0_0_044923_out_i", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_044923_out", "role": "i" }} , 
 	{ "name": "p_0_0_044923_out_o", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "p_0_0_044923_out", "role": "o" }} , 
 	{ "name": "p_0_0_044923_out_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_0_044923_out", "role": "o_ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4"],
		"CDFG" : "sobel_Pipeline_VITIS_LOOP_76_5",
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
			{"Name" : "p_0_0_0441_lcssa40", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_0_0_0444_lcssa36", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_0_0_0447_lcssa32", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_W", "Type" : "RtlSignal"}]},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "linebuffer", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "linebuffer_2", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "bottom_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "middle", "Type" : "None", "Direction" : "I"},
			{"Name" : "top", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_0_0_044228_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_0_044327_out", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "p_0_0_044526_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_0_044625_out", "Type" : "OVld", "Direction" : "IO"},
			{"Name" : "p_0_0_044824_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_0_044923_out", "Type" : "OVld", "Direction" : "IO"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_76_5", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter2", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter2", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_8_1_1_U13", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_8_1_1_U14", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.sparsemux_7_2_8_1_1_U15", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	sobel_Pipeline_VITIS_LOOP_76_5 {
		p_0_0_0441_lcssa40 {Type I LastRead 0 FirstWrite -1}
		p_0_0_0444_lcssa36 {Type I LastRead 0 FirstWrite -1}
		p_0_0_0447_lcssa32 {Type I LastRead 0 FirstWrite -1}
		gmem1 {Type O LastRead -1 FirstWrite 2}
		empty {Type I LastRead 0 FirstWrite -1}
		linebuffer {Type I LastRead 0 FirstWrite -1}
		linebuffer_1 {Type I LastRead 0 FirstWrite -1}
		linebuffer_2 {Type I LastRead 0 FirstWrite -1}
		bottom_1 {Type I LastRead 0 FirstWrite -1}
		middle {Type I LastRead 0 FirstWrite -1}
		top {Type I LastRead 0 FirstWrite -1}
		p_0_0_044228_out {Type O LastRead -1 FirstWrite 1}
		p_0_0_044327_out {Type IO LastRead 1 FirstWrite 1}
		p_0_0_044526_out {Type O LastRead -1 FirstWrite 1}
		p_0_0_044625_out {Type IO LastRead 1 FirstWrite 1}
		p_0_0_044824_out {Type O LastRead -1 FirstWrite 1}
		p_0_0_044923_out {Type IO LastRead 1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "515", "Max" : "515"}
	, {"Name" : "Interval", "Min" : "515", "Max" : "515"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	p_0_0_0441_lcssa40 { ap_none {  { p_0_0_0441_lcssa40 in_data 0 8 } } }
	p_0_0_0444_lcssa36 { ap_none {  { p_0_0_0444_lcssa36 in_data 0 8 } } }
	p_0_0_0447_lcssa32 { ap_none {  { p_0_0_0447_lcssa32 in_data 0 8 } } }
	 { m_axi {  { m_axi_gmem1_0_AWVALID VALID 1 1 }  { m_axi_gmem1_0_AWREADY READY 0 1 }  { m_axi_gmem1_0_AWADDR ADDR 1 64 }  { m_axi_gmem1_0_AWID ID 1 1 }  { m_axi_gmem1_0_AWLEN SIZE 1 32 }  { m_axi_gmem1_0_AWSIZE BURST 1 3 }  { m_axi_gmem1_0_AWBURST LOCK 1 2 }  { m_axi_gmem1_0_AWLOCK CACHE 1 2 }  { m_axi_gmem1_0_AWCACHE PROT 1 4 }  { m_axi_gmem1_0_AWPROT QOS 1 3 }  { m_axi_gmem1_0_AWQOS REGION 1 4 }  { m_axi_gmem1_0_AWREGION USER 1 4 }  { m_axi_gmem1_0_AWUSER DATA 1 1 }  { m_axi_gmem1_0_WVALID VALID 1 1 }  { m_axi_gmem1_0_WREADY READY 0 1 }  { m_axi_gmem1_0_WDATA FIFONUM 1 8 }  { m_axi_gmem1_0_WSTRB STRB 1 1 }  { m_axi_gmem1_0_WLAST LAST 1 1 }  { m_axi_gmem1_0_WID ID 1 1 }  { m_axi_gmem1_0_WUSER DATA 1 1 }  { m_axi_gmem1_0_ARVALID VALID 1 1 }  { m_axi_gmem1_0_ARREADY READY 0 1 }  { m_axi_gmem1_0_ARADDR ADDR 1 64 }  { m_axi_gmem1_0_ARID ID 1 1 }  { m_axi_gmem1_0_ARLEN SIZE 1 32 }  { m_axi_gmem1_0_ARSIZE BURST 1 3 }  { m_axi_gmem1_0_ARBURST LOCK 1 2 }  { m_axi_gmem1_0_ARLOCK CACHE 1 2 }  { m_axi_gmem1_0_ARCACHE PROT 1 4 }  { m_axi_gmem1_0_ARPROT QOS 1 3 }  { m_axi_gmem1_0_ARQOS REGION 1 4 }  { m_axi_gmem1_0_ARREGION USER 1 4 }  { m_axi_gmem1_0_ARUSER DATA 1 1 }  { m_axi_gmem1_0_RVALID VALID 0 1 }  { m_axi_gmem1_0_RREADY READY 1 1 }  { m_axi_gmem1_0_RDATA FIFONUM 0 8 }  { m_axi_gmem1_0_RLAST LAST 0 1 }  { m_axi_gmem1_0_RID ID 0 1 }  { m_axi_gmem1_0_RFIFONUM LEN 0 11 }  { m_axi_gmem1_0_RUSER DATA 0 1 }  { m_axi_gmem1_0_RRESP RESP 0 2 }  { m_axi_gmem1_0_BVALID VALID 0 1 }  { m_axi_gmem1_0_BREADY READY 1 1 }  { m_axi_gmem1_0_BRESP RESP 0 2 }  { m_axi_gmem1_0_BID ID 0 1 }  { m_axi_gmem1_0_BUSER DATA 0 1 } } }
	empty { ap_none {  { empty in_data 0 64 } } }
	linebuffer { ap_memory {  { linebuffer_address0 mem_address 1 9 }  { linebuffer_ce0 mem_ce 1 1 }  { linebuffer_q0 mem_dout 0 8 } } }
	linebuffer_1 { ap_memory {  { linebuffer_1_address0 mem_address 1 9 }  { linebuffer_1_ce0 mem_ce 1 1 }  { linebuffer_1_q0 mem_dout 0 8 } } }
	linebuffer_2 { ap_memory {  { linebuffer_2_address0 mem_address 1 9 }  { linebuffer_2_ce0 mem_ce 1 1 }  { linebuffer_2_q0 mem_dout 0 8 } } }
	bottom_1 { ap_none {  { bottom_1 in_data 0 2 } } }
	middle { ap_none {  { middle in_data 0 2 } } }
	top { ap_none {  { top in_data 0 2 } } }
	p_0_0_044228_out { ap_vld {  { p_0_0_044228_out out_data 1 8 }  { p_0_0_044228_out_ap_vld out_vld 1 1 } } }
	p_0_0_044327_out { ap_ovld {  { p_0_0_044327_out_i in_data 0 8 }  { p_0_0_044327_out_o out_data 1 8 }  { p_0_0_044327_out_o_ap_vld out_vld 1 1 } } }
	p_0_0_044526_out { ap_vld {  { p_0_0_044526_out out_data 1 8 }  { p_0_0_044526_out_ap_vld out_vld 1 1 } } }
	p_0_0_044625_out { ap_ovld {  { p_0_0_044625_out_i in_data 0 8 }  { p_0_0_044625_out_o out_data 1 8 }  { p_0_0_044625_out_o_ap_vld out_vld 1 1 } } }
	p_0_0_044824_out { ap_vld {  { p_0_0_044824_out out_data 1 8 }  { p_0_0_044824_out_ap_vld out_vld 1 1 } } }
	p_0_0_044923_out { ap_ovld {  { p_0_0_044923_out_i in_data 0 8 }  { p_0_0_044923_out_o out_data 1 8 }  { p_0_0_044923_out_o_ap_vld out_vld 1 1 } } }
}
