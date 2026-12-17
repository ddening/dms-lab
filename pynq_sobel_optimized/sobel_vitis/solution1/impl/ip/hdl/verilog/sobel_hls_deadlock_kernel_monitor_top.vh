
wire kernel_monitor_reset;
wire kernel_monitor_clock;
wire kernel_monitor_report;
assign kernel_monitor_reset = ~ap_rst_n;
assign kernel_monitor_clock = ap_clk;
assign kernel_monitor_report = 1'b0;
wire [4:0] axis_block_sigs;
wire [5:0] inst_idle_sigs;
wire [0:0] inst_block_sigs;
wire kernel_block;

assign axis_block_sigs[0] = ~grp_sobel_Pipeline_VITIS_LOOP_57_1_VITIS_LOOP_58_2_fu_343.stream_in_TDATA_blk_n;
assign axis_block_sigs[1] = ~grp_sobel_Pipeline_VITIS_LOOP_70_3_fu_370.stream_out_TDATA_blk_n;
assign axis_block_sigs[2] = ~grp_sobel_Pipeline_VITIS_LOOP_83_5_fu_388.stream_out_TDATA_blk_n;
assign axis_block_sigs[3] = ~grp_sobel_Pipeline_VITIS_LOOP_131_7_fu_415.stream_out_TDATA_blk_n;
assign axis_block_sigs[4] = ~grp_sobel_Pipeline_VITIS_LOOP_118_6_fu_433.stream_in_TDATA_blk_n;

assign inst_block_sigs[0] = 1'b0;

assign inst_idle_sigs[0] = 1'b0;
assign inst_idle_sigs[1] = grp_sobel_Pipeline_VITIS_LOOP_57_1_VITIS_LOOP_58_2_fu_343.ap_idle;
assign inst_idle_sigs[2] = grp_sobel_Pipeline_VITIS_LOOP_70_3_fu_370.ap_idle;
assign inst_idle_sigs[3] = grp_sobel_Pipeline_VITIS_LOOP_83_5_fu_388.ap_idle;
assign inst_idle_sigs[4] = grp_sobel_Pipeline_VITIS_LOOP_131_7_fu_415.ap_idle;
assign inst_idle_sigs[5] = grp_sobel_Pipeline_VITIS_LOOP_118_6_fu_433.ap_idle;

sobel_hls_deadlock_idx0_monitor sobel_hls_deadlock_idx0_monitor_U (
    .clock(kernel_monitor_clock),
    .reset(kernel_monitor_reset),
    .axis_block_sigs(axis_block_sigs),
    .inst_idle_sigs(inst_idle_sigs),
    .inst_block_sigs(inst_block_sigs),
    .block(kernel_block)
);


always @ (kernel_block or kernel_monitor_reset) begin
    if (kernel_block == 1'b1 && kernel_monitor_reset == 1'b0) begin
        find_kernel_block = 1'b1;
    end
    else begin
        find_kernel_block = 1'b0;
    end
end
