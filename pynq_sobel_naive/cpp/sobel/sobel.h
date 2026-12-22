#include <hls_stream.h>
#include <ap_axi_sdata.h>

// Image dimensions
#define IMG_WIDTH 512
#define IMG_HEIGHT 512

// 8-bit AXI stream data structure
/*
 * data := pixel value (8-bit)
 * keep := byte validity indicator
 * strb := byte strobe
 * user := sieband signal
 * last := end_of_packet indicator
 * id 	:= stream identifier
 * dest := destionation identifier
 * */
typedef ap_axiu<8, 1, 1, 1> data_t;

// Sobel filter function
void sobel(
		hls::stream<data_t>& stream_in,
		hls::stream<data_t>& stream_out
);
