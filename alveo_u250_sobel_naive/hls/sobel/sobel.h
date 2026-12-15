#ifndef SOBEL_H
#define SOBEL_H

#include <ap_int.h>

#define IMG_WIDTH  512
#define IMG_HEIGHT 512

#define IMG_SIZE (IMG_WIDTH * IMG_HEIGHT)

// Sobel filter function
void sobel(
    ap_uint<8>* image_in,
    ap_uint<8>* image_out
);

#endif
