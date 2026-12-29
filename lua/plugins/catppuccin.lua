return {
	"catppuccin/nvim",
	lazy = false,
	name = "catppuccin",
	priority = 1000,
	opts = {
		flavour = "mocha",
		transparent_background = false, -- set to true if you want terminal transparency
		dim_inactive = {
			enabled = true,
			percentage = 0.15,
		},
		integrations = {
			gitsigns = true,
			neo_tree = true,
			treesitter = true,
			harpoon = true,
			snacks = { enabled = true },
			mason = true,
			which_key = true,
			diffview = true,
			native_lualine = { enabled = true },
			noice = true,
			blink_cmp = true,
			render_markdown = true,
		},
		term_colors = true,
	},
	config = function(_, opts)
		require("catppuccin").setup(opts)
		vim.cmd.colorscheme("catppuccin")
	end,
}
