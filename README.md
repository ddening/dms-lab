## Set up the environment

From the project root, sync the project dependencies and register the virtual
environment as a Jupyter kernel:

```bash
uv sync
uv run --group dev python -m ipykernel install --user --name sobel --display-name "Python (sobel)"
```

In VS Code, open `notebook/sobel_filter_hw.ipynb`, choose **Select Kernel**, and
select **Python (sobel)**. The `ipykernel` dependency is included in the
project's `dev` dependency group.

## Run the notebook

Open `notebook/sobel_filter_hw.ipynb` and run its cells from top to bottom. The
notebook loads images from `images/` and FPGA bitstreams from `bitstreams/`
using paths relative to the notebook directory.

- `bitstreams/sobel_naive_baseline.bit`
- `bitstreams/sobel_naive_optimized.bit`

## Project layout

```text
bitstreams/     FPGA bitstreams and hardware handoff files
images/         Input images and reference image data
notebook/       Sobel software and hardware demonstration
```