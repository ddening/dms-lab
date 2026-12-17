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
#include <string.h>

#define OPT_PIPELINE 	 0 // = 0 best
#define OPT_PARTITION	 0 // = 1 best
#define OPT_BIND_STORAGE 0 // = 0 best

void sobel(hls::stream<data_t> &stream_in, hls::stream<data_t> &stream_out) {

	// Hardware interface
#pragma HLS INTERFACE axis port=stream_in
#pragma HLS INTERFACE axis port=stream_out
#pragma HLS INTERFACE ap_ctrl_none port=return

	// Image buffers
	unsigned char image_out[IMG_HEIGHT][IMG_WIDTH];
	unsigned char linebuffer[3][IMG_WIDTH];

#if OPT_BIND_STORAGE
    #pragma HLS BIND_STORAGE variable=image_in type=ram_1p impl=bram
#endif

#if OPT_PARTITION
	#pragma HLS ARRAY_PARTITION variable=image_in cyclic factor=3 dim=1
    #pragma HLS ARRAY_PARTITION variable=image_in cyclic factor=3 dim=2
#endif


	// Read data into linebuffer (Init)
	data_t tmp;
	for(int i = 0; i < 3; i++){
		for (int x = 0; x < IMG_WIDTH; x++){
			tmp = stream_in.read();
			linebuffer[i][x] = (unsigned char)tmp.data;
		}
	}

	// Set top row (border) to 0
	for (int x = 0; x < IMG_WIDTH; x++) {
		image_out[0][x] = 0;
	}


	for(int y = 1; y < IMG_HEIGHT - 1; y++) {

		// Apply 3x3 Sobel filter on linebuffer row
		for (int x = 0; x < IMG_WIDTH; x++){
			if (x == 0 || x == IMG_WIDTH - 1) {
				image_out[y][x] = 0;
			}
			else {
				int gx =
						linebuffer[0][x-1] + 2*linebuffer[1][x-1] + linebuffer[2][x-1]
					   -linebuffer[0][x+1] - 2*linebuffer[1][x+1] - linebuffer[2][x+1];

				int gy =
						linebuffer[0][x-1] + 2*linebuffer[0][x] + linebuffer[0][x+1]
				       -linebuffer[2][x-1] - 2*linebuffer[2][x] - linebuffer[2][x+1];

				int abs_gx = (gx < 0) ? -gx : gx;
				int abs_gy = (gy < 0) ? -gy : gy;
				int g = abs_gx + abs_gy;

				if (g > 255) {
					g = 255;
				}

				image_out[y][x] = (unsigned char) g;
			}
		}

		if (y < IMG_HEIGHT - 2) {
			// Shift bottom two linebuffer up, and read new data row into last buffer
			memcpy(linebuffer[0], linebuffer[1], sizeof(linebuffer[0]));
			memcpy(linebuffer[1], linebuffer[2], sizeof(linebuffer[1]));

			for (int x = 0; x < IMG_WIDTH; x++){
				tmp = stream_in.read();
				linebuffer[2][x] = (unsigned char)tmp.data;
			}
		}
	}

	// Set bottom row (border) to 0
	for (int x = 0; x < IMG_WIDTH; x++) {
		image_out[IMG_HEIGHT - 1][x] = 0;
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
