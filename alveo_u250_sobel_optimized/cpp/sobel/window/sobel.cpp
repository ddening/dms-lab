#include "sobel.h"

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
    ap_uint<8> linebuffer[3][IMG_WIDTH];

    #if OPT_PARTITION
        #pragma HLS ARRAY_PARTITION variable=linebuffer complete dim=1
    #endif

    ap_uint<8> window[3][3];

    #if OPT_PARTITION
        #pragma HLS ARRAY_PARTITION variable=window complete dim=0
    #endif

    #if OPT_BIND_STORAGE
        #pragma HLS BIND_STORAGE variable=linebuffer type=ram_1p impl=lutram
    #endif

    // Read first three rows from DDR
    for (int x = 0; x < IMG_WIDTH; x++) {

        #if OPT_PIPELINE
             #pragma HLS PIPELINE II=1
        #endif

        linebuffer[0][x] = (unsigned char)image_in[x];
        linebuffer[1][x] = (unsigned char)image_in[IMG_WIDTH + x];
    }

    // Top border = 0
    for (int x = 0; x < IMG_WIDTH; x++) {

        #if OPT_PIPELINE
            #pragma HLS PIPELINE II=1
        #endif

        image_out[x] = 0;
    }

    // Row indices, used to swap rows without memcpy
    int top = 0;
    int middle = 1;
    int bottom = 2;

    for (int y = 2; y < IMG_HEIGHT; y++) {

        // Read next row into third line of linebuffer
        for(int x = 0; x < IMG_WIDTH; x++){
            #if OPT_PIPELINE
                #pragma HLS PIPELINE II=1
            #endif

            linebuffer[bottom][x] = (unsigned char)image_in[y * IMG_WIDTH + x];
        }


        // Left border pixel = 0
        image_out[(y - 1) * IMG_WIDTH] = 0;

        // Apply 3x3 Sobel filter
        for (int x = 0; x < IMG_WIDTH; x++) {

            #if OPT_PIPELINE
                #pragma HLS PIPELINE II=1
            #endif

            // Read column from left to right
            ap_uint<8> p0 = linebuffer[top][x];
            ap_uint<8> p1 = linebuffer[middle][x];
            ap_uint<8> p2 = linebuffer[bottom][x];

            // Shift window left
            window[0][0] = window[0][1];
            window[0][1] = window[0][2];
            window[0][2] = p0;

            window[1][0] = window[1][1];
            window[1][1] = window[1][2];
            window[1][2] = p1;

            window[2][0] = window[2][1];
            window[2][1] = window[2][2];
            window[2][2] = p2;

            // Skip calculation for the first two reads, wait until three columns are available
            // with valid values
            if(x >= 2 && x < IMG_WIDTH) {

                int gx =
                    window[0][0] + 2*window[1][0] + window[2][0]
                  - window[0][2] - 2*window[1][2] - window[2][2];

                int gy =
                    window[0][0] + 2*window[0][1] + window[0][2]
                  - window[2][0] - 2*window[2][1] - window[2][2];

                int abs_gx = (gx < 0) ? -gx : gx;
                int abs_gy = (gy < 0) ? -gy : gy;

                int g = abs_gx + abs_gy;

                if (g > 255) {
                    g = 255;
                }

                // min(x) = 2 => (x - 1) => min(x_left) = 1, x@0 = 0 (left border)
                image_out[(y - 1) * IMG_WIDTH + (x - 1)] = (ap_uint<8>)g;
            }
        }

        // Right border pixel = 0
        image_out[y * IMG_WIDTH - 1] = 0;

        // Shift linebuffer without memcpy
        int temp = top;
        top = middle;
        middle = bottom;
        bottom = temp;

    }

    // Bottom border
    for (int x = 0; x < IMG_WIDTH; x++) {

        #if OPT_PIPELINE
            #pragma HLS PIPELINE II=1
        #endif

        image_out[(IMG_HEIGHT - 1) * IMG_WIDTH + x] = 0;
    }
}
