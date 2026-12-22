/*
 * - Read image from stream_in
 * - Store in image_in
 *
 * - Process image with 3x3 kernel
 * - Store in image_out
 *
 * - Read image_out and send through stream_out
 * */


#include "sobel.h"

#define OPT_PIPELINE 	 0 // = 0 best
#define OPT_PARTITION	 0 // = 1 best
#define OPT_BIND_STORAGE 0 // = 0 best

void sobel(hls::stream<data_t> &stream_in, hls::stream<data_t> &stream_out) {

	// Hardware interface
#pragma HLS INTERFACE axis port=stream_in
#pragma HLS INTERFACE axis port=stream_out
#pragma HLS INTERFACE ap_ctrl_none port=return

	// Image buffers
	unsigned char image_in[IMG_HEIGHT][IMG_WIDTH];
	unsigned char image_out[IMG_HEIGHT][IMG_WIDTH];

#if OPT_BIND_STORAGE
    #pragma HLS BIND_STORAGE variable=image_in type=ram_1p impl=bram
#endif

#if OPT_PARTITION
	#pragma HLS ARRAY_PARTITION variable=image_in cyclic factor=3 dim=1
    #pragma HLS ARRAY_PARTITION variable=image_in cyclic factor=3 dim=2
#endif

	// Read image from AXI stream
	for (int y = 0; y < IMG_HEIGHT; y++) {
		for (int x = 0; x < IMG_WIDTH; x++) {

			#if OPT_PIPELINE
				#pragma HLS PIPELINE II=1
			#endif

			data_t tmp = stream_in.read();
			image_in[y][x] = (unsigned char)tmp.data;
		}
	}

	// Apply 3x3 Sobel filter
	for (int y = 0; y < IMG_HEIGHT; y++) {
		for (int x = 0; x < IMG_WIDTH; x++) {

			#if OPT_PIPELINE
				#pragma HLS PIPELINE II=1
			#endif

			// Set borders to zero
			if (x == 0 || x == IMG_WIDTH - 1 || y == 0 || y == IMG_HEIGHT - 1) {
				image_out[y][x] = 0;
			} else {
				int gx = image_in[y - 1][x - 1] + 2 * image_in[y][x - 1]
						+ image_in[y + 1][x - 1] - image_in[y - 1][x + 1]
						- 2 * image_in[y][x + 1] - image_in[y + 1][x + 1];

				int gy = image_in[y - 1][x - 1] + 2 * image_in[y - 1][x]
						+ +image_in[y - 1][x + 1] - image_in[y + 1][x - 1]
						- 2 * image_in[y + 1][x] - image_in[y + 1][x + 1];

				int abs_gx = (gx < 0) ? -gx : gx;
				int abs_gy = (gy < 0) ? -gy : gy;
				int g = abs_gx + abs_gy;

				if (g > 255) {
					g = 255;
				}

				image_out[y][x] = (unsigned char) g;
			}
		}
	}

	// Write image to AXI stream
	for (int y = 0; y < IMG_HEIGHT; y++) {
		for (int x = 0; x < IMG_WIDTH; x++) {

			#if OPT_PIPELINE
				#pragma HLS PIPELINE II=1
			#endif

			data_t tmp;
			tmp.data = image_out[y][x];
			tmp.keep = 1;
			tmp.strb = 1;
			tmp.user = 0;
			tmp.id = 0;
			tmp.dest = 0;

			// Tell DMA infra that current stream packet has ended
			tmp.last = (y == IMG_HEIGHT - 1 && x == IMG_WIDTH - 1);

			stream_out.write(tmp);
		}
	}
}
