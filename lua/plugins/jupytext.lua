return {
  "GCBallesteros/jupytext.nvim",
  event = { "BufReadPre *.ipynb" },
  opts = {
    style = "markdown",
    output_extension = "md",
    force_ft = "markdown",
  },
}
