#include <iostream>
#include <fstream>
#include <string>
#include "sobel.h"

using namespace std;

// Read an 8-bit grayscale image in binary PGM (P5) format.
static bool read_pgm(const char* filename, unsigned char image[IMG_HEIGHT][IMG_WIDTH])
{
	// Open the image file in binary mode.
	ifstream file(filename, ios::binary);
    if (!file)
    {
        cerr << "Cannot open " << filename << endl;
        return false;
    }

    // Read and check the image header (format, dimensions, and pixel range).
    string format;
    int width, height, maxval;
    file >> format >> width >> height >> maxval;
    file.get();

    if (!file || format != "P5" || width != IMG_WIDTH || height != IMG_HEIGHT || maxval != 255)
    {
        cerr << "Invalid PGM format or image size: " << filename << endl;
        return false;
    }

    // Read the grayscale pixel values into the image array.
    file.read((char*)image, IMG_WIDTH * IMG_HEIGHT);

    if (!file)
    {
        cerr << "Cannot read image pixels: " << filename << endl;
        return false;
    }

    return true;
}

int main()
{
	// Create input and output streams for the Sobel filter.
	hls::stream<data_t> stream_in;
    hls::stream<data_t> stream_out;

    // Allocate arrays for the input image and expected output.
    unsigned char img[IMG_HEIGHT][IMG_WIDTH];
    unsigned char golden[IMG_HEIGHT][IMG_WIDTH];

    // Load the input image and the precomputed reference image.
    if (!read_pgm("lenna.pgm", img) || !read_pgm("golden.pgm", golden))
        return 1;

    // Send pixels to input AXI stream
    for (int y=0; y<IMG_HEIGHT; y++)
    {
      for (int x=0; x<IMG_WIDTH; x++)
      {
        data_t tmp;
        tmp.data = img[y][x];
        tmp.keep = 1;
        tmp.strb = 1;
        tmp.user = 0;
        tmp.id = 0;
        tmp.dest = 0;
        tmp.last = (y==IMG_HEIGHT-1 && x==IMG_WIDTH-1); // Tell DMA infra that current stream packet has ended
        stream_in.write(tmp);
      }
    }

    // Call your hardware Sobel filter core here.
    sobel(stream_in, stream_out);

    // Save the hardware result and compare with the precomputed reference.
    int error_cnt = 0;

    ofstream output("fpga.pgm", ios::binary);

    if (!output)
    {
        cerr << "Cannot create fpga.pgm" << endl;
        return 1;
    }

    // Write the PGM header for the generated output image.
    output << "P5\n" << IMG_WIDTH << " " << IMG_HEIGHT << "\n255\n";

    for (int y=0; y<IMG_HEIGHT; y++)
    {
      for (int x=0; x<IMG_WIDTH; x++)
      {
    	  // Check that the filter produced an output pixel.
    	  if (stream_out.empty())
        {
            cerr << "Missing output pixel at (" << x << ", " << y << ")" << endl;
            return 1;
        }

    	  // Read the output pixel and save it to fpga.pgm.
    	  data_t tmp = stream_out.read();
        unsigned char pixel = (unsigned char)tmp.data;

        output.write((char*)&pixel, 1);

        // Compare interior pixels; ignore image borders.
        if (x>0 && x<IMG_WIDTH-1 && y>0 && y<IMG_HEIGHT-1 && pixel != golden[y][x])
            error_cnt++;
      }
    }

    output.close();

    // Report the number of pixels that differ from the reference.
    cout << "Error count (pixel mismatches): " << error_cnt << endl;

    // Return success only when all compared pixels match.
    return (error_cnt == 0) ? 0 : 1;
}
