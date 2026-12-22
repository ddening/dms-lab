
#include "sobel.h"
#include <string.h>

#define OPT_PIPELINE       1
#define OPT_PARTITION      1
#define OPT_BIND_STORAGE   0

void sobel(ap_uint<8>* image_in, ap_uint<8>* image_out) {

    // Hardware interfaces
    #pragma HLS INTERFACE m_axi port=image_in  offset=slave bundle=gmem0
    #pragma HLS INTERFACE m_axi port=image_out offset=slave bundle=gmem1

    #pragma HLS INTERFACE s_axilite port=image_in  bundle=control
    #pragma HLS INTERFACE s_axilite port=image_out bundle=control
    #pragma HLS INTERFACE s_axilite port=return    bundle=control

    // Three-row line buffer
    unsigned char linebuffer[3][IMG_WIDTH];

    #if OPT_PARTITION
        #pragma HLS ARRAY_PARTITION variable=linebuffer complete dim=1
        #pragma HLS ARRAY_PARTITION variable=linebuffer cyclic factor=3 dim=2
    #endif

    #if OPT_BIND_STORAGE
        #pragma HLS BIND_STORAGE variable=linebuffer type=ram_1p impl=lutram
    #endif

    // Read first three rows from DDR
    for (int i = 0; i < 3; i++) {
        for (int x = 0; x < IMG_WIDTH; x++) {

            #if OPT_PIPELINE
                #pragma HLS PIPELINE II=1
            #endif

            linebuffer[i][x] = (unsigned char)image_in[i * IMG_WIDTH + x];
        }
    }

    // Top border
    for (int x = 0; x < IMG_WIDTH; x++) {

        #if OPT_PIPELINE
            #pragma HLS PIPELINE II=1
        #endif

        image_out[x] = 0;
    }

    // Process valid rows
    for (int y = 1; y < IMG_HEIGHT - 1; y++) {

        // Apply 3x3 Sobel filter
        for (int x = 0; x < IMG_WIDTH; x++) {

            #if OPT_PIPELINE
                #pragma HLS PIPELINE II=1
            #endif

            if (x == 0 || x == IMG_WIDTH - 1) {
                image_out[y * IMG_WIDTH + x] = 0;
            }
            else {

                int gx =
                    linebuffer[0][x-1] + 2*linebuffer[1][x-1] + linebuffer[2][x-1]
                  - linebuffer[0][x+1] - 2*linebuffer[1][x+1] - linebuffer[2][x+1];

                int gy =
                    linebuffer[0][x-1] + 2*linebuffer[0][x] + linebuffer[0][x+1]
                  - linebuffer[2][x-1] - 2*linebuffer[2][x] - linebuffer[2][x+1];

                int abs_gx = (gx < 0) ? -gx : gx;
                int abs_gy = (gy < 0) ? -gy : gy;

                int g = abs_gx + abs_gy;

                if (g > 255) {
                    g = 255;
                }

                image_out[y * IMG_WIDTH + x] = (unsigned char)g;
            }
        }

        // Shift and load next row
        if (y < IMG_HEIGHT - 2) {

            memcpy(linebuffer[0], linebuffer[1], sizeof(linebuffer[0]));
            memcpy(linebuffer[1], linebuffer[2], sizeof(linebuffer[1]));

            for (int x = 0; x < IMG_WIDTH; x++) {

            #if OPT_PIPELINE
                #pragma HLS PIPELINE II=1
            #endif

                linebuffer[2][x] =
                    (unsigned char)image_in[(y + 2) * IMG_WIDTH + x];
            }
        }
    }

    // Bottom border
    for (int x = 0; x < IMG_WIDTH; x++) {

        #if OPT_PIPELINE
            #pragma HLS PIPELINE II=1
        #endif

        image_out[(IMG_HEIGHT - 1) * IMG_WIDTH + x] = 0;
    }
}
