vim.g.mapleader = " "
-- Dedicated venv for Neovim's Python host (pynvim, jupyter_client, debugpy).
-- Create with: uv venv ~/.local/share/nvim/py && uv pip install --python ~/.local/share/nvim/py pynvim jupyter_client debugpy
local nvim_py = vim.fn.stdpath("data") .. "/py/bin/python"
vim.g.python3_host_prog = vim.fn.executable(nvim_py) == 1 and nvim_py or vim.fn.exepath("python3")

-- Set WORK_MACHINE=1 in your shell on work laptops to disable personal/telemetry plugins
-- (wakatime, neocursor, avante, the Hermes server registry).
vim.g.work_machine = vim.env.WORK_MACHINE ~= nil and vim.env.WORK_MACHINE ~= "" and vim.env.WORK_MACHINE ~= "0"

-- Indentation
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = false
vim.opt.incsearch = true

-- Visual improvements
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.linespace = 2
vim.opt.colorcolumn = "100"
vim.opt.fillchars = { eob = " ", vert = "│", horiz = "─", horizup = "┴", horizdown = "┬", vertleft = "┤", vertright = "├", verthoriz = "┼" }
vim.opt.guifont = "JetBrainsMono Nerd Font:h15"
vim.opt.pumblend = 10
vim.opt.winblend = 10
vim.opt.pumheight = 12

-- Editing
vim.opt.wrap = false
vim.opt.breakindent = true
vim.opt.undofile = true

-- Splits
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Better UX
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.completeopt = "menu,menuone,noselect"
vim.opt.showmode = false

-- Folding (treesitter-based, opens unfolded by default)
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldenable = false
vim.opt.foldlevel = 99

-- Free cursor movement in visual block mode
vim.opt.virtualedit = "block"

-- Smooth scrolling — handled by snacks.scroll for animated easing
-- (snacks.scroll provides the animation; don't enable native smoothscroll too)

-- Unified float window borders (nvim 0.11+)
vim.o.winborder = "rounded"

-- Per-project config (nvim 0.11+, walks parent dirs in 0.12+)
vim.o.exrc = true
vim.o.secure = true

-- Swap files in dedicated directory to avoid E325 conflicts with jupytext
local swapdir = vim.fn.expand("~/.cache/nvim/swap//")
if vim.fn.isdirectory(swapdir) == 0 then
	vim.fn.mkdir(swapdir, "p")
end
vim.opt.directory = swapdir
