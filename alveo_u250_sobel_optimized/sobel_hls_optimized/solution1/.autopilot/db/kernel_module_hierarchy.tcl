set ModuleHierarchy {[{
"Name" : "sobel","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_sobel_Pipeline_VITIS_LOOP_32_1_VITIS_LOOP_33_2_fu_180","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_32_1_VITIS_LOOP_33_2","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_sobel_Pipeline_VITIS_LOOP_44_3_fu_196","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_44_3","ID" : "4","Type" : "pipeline"},]},
	{"Name" : "grp_sobel_Pipeline_VITIS_LOOP_108_7_fu_250","ID" : "5","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_108_7","ID" : "6","Type" : "pipeline"},]},],
"SubLoops" : [
	{"Name" : "VITIS_LOOP_54_4","ID" : "7","Type" : "no",
	"SubInsts" : [
	{"Name" : "grp_sobel_Pipeline_VITIS_LOOP_57_5_fu_203","ID" : "8","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_57_5","ID" : "9","Type" : "pipeline"},]},
	{"Name" : "grp_sobel_Pipeline_4_fu_220","ID" : "10","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "Loop 1","ID" : "11","Type" : "pipeline"},]},
	{"Name" : "grp_sobel_Pipeline_5_fu_230","ID" : "12","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "Loop 1","ID" : "13","Type" : "pipeline"},]},
	{"Name" : "grp_sobel_Pipeline_VITIS_LOOP_95_6_fu_240","ID" : "14","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_95_6","ID" : "15","Type" : "pipeline"},]},]},]
}]}