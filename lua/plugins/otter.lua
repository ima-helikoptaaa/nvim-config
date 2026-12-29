return {
  "jmbuhr/otter.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  ft = "markdown",
  opts = {
    buffers = {
      set_filetype = true,
      write_to_disk = false,
    },
  },
  keys = {
    {
      "<leader>mO",
      function()
        require("otter").activate({ "python" }, true, true, nil)
      end,
      ft = "markdown",
      desc = "Activate Otter (LSP in cells)",
    },
  },
  config = function(_, opts)
    require("otter").setup(opts)

    local function try_activate(buf)
      buf = buf or 0
      if vim.b[buf].otter_activated then
        return
      end
      vim.b[buf].otter_activated = true
      vim.schedule(function()
        require("otter").activate({ "python" }, true, true, nil)
      end)
    end

    -- Activate for current buffer if it's a notebook (jupytext already converted it)
    if vim.api.nvim_buf_get_name(0):match("%.ipynb$") then
      try_activate(0)
    end

    -- Set up for future notebooks
    local group = vim.api.nvim_create_augroup("OtterAutoActivate", { clear = true })
    vim.api.nvim_create_autocmd("BufReadPost", {
      pattern = "*.ipynb",
      group = group,
      callback = function(args)
        try_activate(args.buf)
      end,
    })
  end,
}
