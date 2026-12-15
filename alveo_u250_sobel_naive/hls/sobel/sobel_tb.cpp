
#include <iostream>
#include <fstream>
#include <string>
#include "sobel.h"

using namespace std;

static bool read_pgm(
    const char* filename,
    ap_uint<8> image[IMG_SIZE])
{
    ifstream file(filename, ios::binary);

    if (!file) {
        cerr << "Cannot open " << filename << endl;
        return false;
    }

    string format;
    int width, height, maxval;

    file >> format >> width >> height >> maxval;
    file.get();

    if (!file || format != "P5" ||
        width != IMG_WIDTH || height != IMG_HEIGHT ||
        maxval != 255) {
        cerr << "Invalid PGM format or image size: "
             << filename << endl;
        return false;
    }

    unsigned char pixel;

    for (int i = 0; i < IMG_SIZE; i++) {
        if (!file.read((char*)&pixel, 1)) {
            cerr << "Cannot read image pixels: "
                 << filename << endl;
            return false;
        }

        image[i] = pixel;
    }

    return true;
}

int main()
{
    ap_uint<8> image_in[IMG_SIZE];
    ap_uint<8> image_out[IMG_SIZE];
    ap_uint<8> golden[IMG_SIZE];

    if (!read_pgm("lenna.pgm", image_in) ||
        !read_pgm("golden.pgm", golden)) {
        return 1;
    }

    // Execute Sobel kernel
    sobel(image_in, image_out);

    int error_cnt = 0;

    ofstream output("fpga.pgm", ios::binary);

    if (!output) {
        cerr << "Cannot create fpga.pgm" << endl;
        return 1;
    }

    output << "P5\n" << IMG_WIDTH << " "
           << IMG_HEIGHT << "\n255\n";

    for (int y = 0; y < IMG_HEIGHT; y++) {
        for (int x = 0; x < IMG_WIDTH; x++) {

            unsigned char pixel = (unsigned char)
                image_out[y * IMG_WIDTH + x];

            output.write((char*)&pixel, 1);

            if (x > 0 && x < IMG_WIDTH - 1 &&
                y > 0 && y < IMG_HEIGHT - 1 &&
                pixel != (unsigned char)
                    golden[y * IMG_WIDTH + x]) {
                error_cnt++;
            }
        }
    }

    output.close();

    cout << "Error count (pixel mismatches): "
         << error_cnt << endl;

    return (error_cnt == 0) ? 0 : 1;
}
