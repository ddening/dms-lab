set ModuleHierarchy {[{
"Name" : "sobel","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_sobel_Pipeline_VITIS_LOOP_32_1_VITIS_LOOP_33_2_fu_373","ID" : "1","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_32_1_VITIS_LOOP_33_2","ID" : "2","Type" : "pipeline"},]},
	{"Name" : "grp_sobel_Pipeline_VITIS_LOOP_44_3_fu_389","ID" : "3","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_44_3","ID" : "4","Type" : "pipeline"},]},
	{"Name" : "grp_sobel_Pipeline_VITIS_LOOP_108_7_fu_423","ID" : "5","Type" : "sequential",
		"SubLoops" : [
		{"Name" : "VITIS_LOOP_108_7","ID" : "6","Type" : "pipeline"},]},],
"SubLoops" : [
	{"Name" : "VITIS_LOOP_54_4","ID" : "7","Type" : "no",
	"SubInsts" : [
	{"Name" : "grp_sobel_Pipeline_VITIS_LOOP_57_5_fu_396","ID" : "8","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_57_5","ID" : "9","Type" : "pipeline"},]},
	{"Name" : "grp_sobel_Pipeline_VITIS_LOOP_95_6_fu_413","ID" : "10","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_95_6","ID" : "11","Type" : "pipeline"},]},],
	"SubLoops" : [
	{"Name" : "VITIS_LOOP_54_4.1","ID" : "12","Type" : "no"},
	{"Name" : "VITIS_LOOP_54_4.2","ID" : "13","Type" : "no"},]},]
}]}