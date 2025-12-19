return {
	"akinsho/toggleterm.nvim",
	version = "*",
	keys = {
		{ [[<c-\>]], "<cmd>ToggleTerm<cr>", desc = "Toggle Terminal" },
		{ "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", desc = "Float Terminal" },
		{ "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>", desc = "Vertical Terminal" },
		{ "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Horizontal Terminal" },
		{ "<Esc>", [[<C-\><C-n>]], mode = "t", desc = "Exit Terminal Mode" },
		{ "<C-h>", [[<Cmd>wincmd h<CR>]], mode = "t", desc = "Go to Left Window" },
		{ "<C-j>", [[<Cmd>wincmd j<CR>]], mode = "t", desc = "Go to Lower Window" },
		{ "<C-k>", [[<Cmd>wincmd k<CR>]], mode = "t", desc = "Go to Upper Window" },
		{ "<C-l>", [[<Cmd>wincmd l<CR>]], mode = "t", desc = "Go to Right Window" },
	},
	opts = {
		size = function(term)
			if term.direction == "horizontal" then
				return 15
			elseif term.direction == "vertical" then
				return vim.o.columns * 0.4
			end
		end,
		direction = "float",
		float_opts = {
			border = "curved",
		},
	},
}
