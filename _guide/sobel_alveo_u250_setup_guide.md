# Sobel HLS Kernel on Alveo U250

Reproducible build and execution guide for the **Alveo U250** using
**Vitis HLS/Vitis 2024.2**, the **U250 2022.1 platform**, and **XRT** on
a Linux cluster.

This guide covers the HLS kernel and `.xclbin` build. The XRT host
application is a separate final step.

## 1. Prerequisites

-   Linux x86-64 machine with access to an Alveo U250.
-   Xilinx Vitis 2024.2.
-   Xilinx Vitis HLS 2024.2.
-   XRT installed and configured.
-   U250 deployment platform matching the installed card shell.
-   A working C++ compiler and `make`.

The setup used in this guide:

  Component          Version / value
  ------------------ -----------------------------------------
  Vitis              2024.2
  Vitis HLS          2024.2
  XRT                2.19.194
  Alveo platform     `xilinx_u250_gen3x16_xdma_4_1_202210_1`
  Platform version   202210.1
  FPGA part          `xcu250-figd2104-2L-e`
  Board              `xilinx.com:au250:1.4`
  Target             `hw`

> The platform must match the shell installed on the card. Do not select
> a platform solely because it says "U250".

## 2. Check the U250 and XRT installation

Check that the card is visible:

``` bash
xbutil examine
```

Check the installed XRT version:

``` bash
xbutil --version
```

The card used for this setup reported the shell:

``` text
xilinx_u250_gen3x16_xdma_shell_4_1
```

If the card or shell is not detected, resolve the driver/XRT/platform
installation with the cluster administrator before continuing.

## 3. Install or source Vitis and Vitis HLS

The cluster installation used these paths:

``` bash
source /data/Xilinx/Vitis/2024.2/settings64.sh
source /data/Xilinx/Vitis_HLS/2024.2/settings64.sh
```

Confirm that the tools are available:

``` bash
which v++
which vitis_hls
```

The commands should resolve to the 2024.2 installations.

## 4. Download and install the U250 platform files

Download the **Alveo U250 deployment platform** from AMD/Xilinx's
official downloads:

-   AMD Adaptive Computing downloads:
    https://www.xilinx.com/support/download.html
-   Alveo U250 product page:
    https://www.amd.com/en/products/accelerators/alveo/u250.html

Find the deployment platform archive for the U250 that corresponds to
the card's installed shell. For this setup, the platform archive was:

``` text
xilinx_u250_gen3x16_xdma_4_1_202210_1
```

The platform version is `202210.1`. The platform metadata identifies the
board as `xilinx.com:au250:1.4` and the part as `xcu250-figd2104-2L-e`.

Transfer the downloaded archive to the cluster, then extract it. For
example, if it is a `.tar.gz` archive:

``` bash
mkdir -p ~/xilinx_platforms/u250
tar -xzf <downloaded-platform-archive>.tar.gz -C ~/xilinx_platforms/u250
```

If the downloaded file uses a different archive format, use the matching
extraction command.

Set the platform path. Adjust it if the extracted directory differs:

``` bash
export PLATFORM="$HOME/xilinx_platforms/u250/opt/xilinx/platforms/xilinx_u250_gen3x16_xdma_4_1_202210_1/xilinx_u250_gen3x16_xdma_4_1_202210_1.xpfm"
```

Verify the platform:

``` bash
platforminfo -p "$PLATFORM"
```

Check that the output identifies:

-   Platform: `gen3x16_xdma_4_1`
-   Board: `xilinx.com:au250:1.4`
-   Part: `xcu250-figd2104-2L-e`
-   Version: `202210.1`

If the platform reports a different board/part or does not match the
card's shell, stop and obtain the correct platform.

## 5. Prepare the Sobel project

Create a project directory and place these files in it:

``` text
sobel/
├── sobel.cpp
├── sobel.h
├── sobel_tb.cpp
├── lenna.pgm
├── golden.pgm
└── run_hls.tcl
```

The HLS top-level function uses memory-mapped pointer interfaces:

``` cpp
void sobel(ap_uint<8>* image_in, ap_uint<8>* image_out);
```

Example header (`sobel.h`):

``` cpp
#ifndef SOBEL_H
#define SOBEL_H

#include <ap_int.h>

#define IMG_WIDTH  512
#define IMG_HEIGHT 512
#define IMG_SIZE (IMG_WIDTH * IMG_HEIGHT)

void sobel(ap_uint<8>* image_in, ap_uint<8>* image_out);

#endif
```

The top-level function in `sobel.cpp` must expose AXI memory-mapped
ports and an AXI-Lite control interface:

``` cpp
#pragma HLS INTERFACE m_axi port=image_in  offset=slave bundle=gmem0
#pragma HLS INTERFACE m_axi port=image_out offset=slave bundle=gmem1
#pragma HLS INTERFACE s_axilite port=image_in  bundle=control
#pragma HLS INTERFACE s_axilite port=image_out bundle=control
#pragma HLS INTERFACE s_axilite port=return    bundle=control
```

The implementation should read the input image from `image_in`, process
it, and write the result to `image_out`. Keep the testbench and golden
image consistent with the kernel's image dimensions and pixel format.

## 6. Configure the HLS build

Create `run_hls.tcl`:

``` tcl
open_project sobel_hls
set_top sobel

add_files sobel.cpp
add_files -tb sobel_tb.cpp
add_files -tb lenna.pgm
add_files -tb golden.pgm

open_solution "solution1" -flow_target vivado
set_part {xcu250-figd2104-2L-e}
create_clock -period 3.33

csim_design
config_export -format xo
csynth_design
export_design -format xo

exit
```

The test images are added with `-tb` so that HLS C simulation can find
them from its simulation working directory.

The order matters: configure the export format **before**
`csynth_design`, then export the synthesized design.

Run HLS from the project directory:

``` bash
vitis_hls -f run_hls.tcl
```

The C simulation should report zero pixel mismatches against
`golden.pgm`. Synthesis and export should complete successfully.

The expected kernel object is:

``` text
sobel_hls/solution1/impl/export.xo
```

## 7. Link the kernel for the U250

With the Vitis environment sourced and `PLATFORM` set, run:

``` bash
v++ -l -t hw --platform "$PLATFORM" \
    sobel_hls/solution1/impl/export.xo \
    -o sobel.xclbin
```

This links the HLS kernel with the U250 platform. It replaces the manual
Vivado block-design workflow used in the earlier PYNQ setup: the
platform provides the device infrastructure, and the host uses XRT to
communicate with the kernel.

The expected output is:

``` text
sobel.xclbin
```

Check that it exists:

``` bash
ls -lh sobel.xclbin
```

## 8. Next: run the kernel using XRT

The `.xclbin` is the hardware binary; it does not run by itself. A host
application is required.

The next implementation step is a Python XRT host program that:

1.  Opens the U250 device.
2.  Loads `sobel.xclbin`.
3.  Creates input and output buffers using XRT.
4.  Copies the PGM pixel data into the input buffer.
5.  Launches the `sobel` kernel.
6.  Copies the output buffer back to host memory.
7.  Compares the result with `golden.pgm`.

For validation, compare the same pixel region and boundary behavior as
the HLS testbench. Measure kernel execution time separately from
host/device transfer time.

## 9. Important notes

-   **Do not mix tool versions casually.** This setup builds both the
    HLS kernel object and the final binary with Vitis/Vitis HLS 2024.2.
-   **Platform compatibility matters.** The platform's shell must match
    the shell installed on the physical U250.
-   **The `.xo` is not the final FPGA binary.** `v++ -l` produces the
    `.xclbin`.
-   **No custom Vivado DMA block design is required** for this
    memory-mapped XRT kernel flow.
-   **The HLS C simulation is not hardware validation.** Run the XRT
    host application on the actual U250 and compare its output with the
    golden image.
