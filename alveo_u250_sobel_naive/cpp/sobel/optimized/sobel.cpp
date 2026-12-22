
#include "sobel.h"

#define OPT_PIPELINE       1
#define OPT_PARTITION      1
#define OPT_BIND_STORAGE   1

void sobel(ap_uint<8>* image_in, ap_uint<8>* image_out) {

    // Hardware interfaces
    #pragma HLS INTERFACE m_axi port=image_in  offset=slave bundle=gmem0
    #pragma HLS INTERFACE m_axi port=image_out offset=slave bundle=gmem1

    #pragma HLS INTERFACE s_axilite port=image_in  bundle=control
    #pragma HLS INTERFACE s_axilite port=image_out bundle=control
    #pragma HLS INTERFACE s_axilite port=return    bundle=control

    // Image buffers
    unsigned char local_in[IMG_HEIGHT][IMG_WIDTH];
    unsigned char local_out[IMG_HEIGHT][IMG_WIDTH];

#if OPT_BIND_STORAGE
    #pragma HLS BIND_STORAGE variable=local_in type=ram_1p impl=bram
#endif

#if OPT_PARTITION
    #pragma HLS ARRAY_PARTITION variable=local_in cyclic factor=3 dim=1
    #pragma HLS ARRAY_PARTITION variable=local_in cyclic factor=3 dim=2
#endif

    // Read image from DDR
    for (int y = 0; y < IMG_HEIGHT; y++) {
        for (int x = 0; x < IMG_WIDTH; x++) {
            #if OPT_PIPELINE
                #pragma HLS PIPELINE II=1
            #endif
            local_in[y][x] = image_in[y * IMG_WIDTH + x];
        }
    }

    // Apply 3x3 Sobel filter
    for (int y = 0; y < IMG_HEIGHT; y++) {
        for (int x = 0; x < IMG_WIDTH; x++) {
            #if OPT_PIPELINE
                #pragma HLS PIPELINE II=1
            #endif

            if (x == 0 || x == IMG_WIDTH - 1 ||
                y == 0 || y == IMG_HEIGHT - 1) {
                local_out[y][x] = 0;
            } else {
                int gx = local_in[y - 1][x - 1]
                       + 2 * local_in[y][x - 1]
                       + local_in[y + 1][x - 1]
                       - local_in[y - 1][x + 1]
                       - 2 * local_in[y][x + 1]
                       - local_in[y + 1][x + 1];

                int gy = local_in[y - 1][x - 1]
                       + 2 * local_in[y - 1][x]
                       + local_in[y - 1][x + 1]
                       - local_in[y + 1][x - 1]
                       - 2 * local_in[y + 1][x]
                       - local_in[y + 1][x + 1];

                int abs_gx = (gx < 0) ? -gx : gx;
                int abs_gy = (gy < 0) ? -gy : gy;
                int g = abs_gx + abs_gy;

                if (g > 255)
                    g = 255;

                local_out[y][x] = (unsigned char)g;
            }
        }
    }

    // Write result to DDR
    for (int y = 0; y < IMG_HEIGHT; y++) {
        for (int x = 0; x < IMG_WIDTH; x++) {
            #if OPT_PIPELINE
                #pragma HLS PIPELINE II=1
            #endif
            image_out[y * IMG_WIDTH + x] = local_out[y][x];
        }
    }
}
