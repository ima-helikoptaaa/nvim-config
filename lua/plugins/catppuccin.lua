return {
	"catppuccin/nvim",
	lazy = false,
	name = "catppuccin",
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "mocha",
			background = {
				light = "latte",
				dark = "mocha",
			},
			transparent_background = false,
			show_end_of_buffer = false,
			term_colors = true,
			dim_inactive = {
				enabled = true,
				shade = "dark",
				percentage = 0.15,
			},
			no_italic = false,
			no_bold = false,
			no_underline = false,
			styles = {
				comments = { "italic" },
				conditionals = { "italic" },
				loops = {},
				functions = { "bold" },
				keywords = { "italic" },
				strings = {},
				variables = {},
				numbers = {},
				booleans = { "bold", "italic" },
				properties = {},
				types = { "bold" },
				operators = {},
			},
			color_overrides = {},
			custom_highlights = {},
			integrations = {
				treesitter = true,
				cmp = true,
				gitsigns = true,
				telescope = {
					enabled = true,
				},
				notify = true,
				mini = {
					enabled = true,
					indentscope_color = "",
				},
				native_lsp = {
					enabled = true,
					virtual_text = {
						errors = { "italic" },
						hints = { "italic" },
						warnings = { "italic" },
						information = { "italic" },
					},
					underlines = {
						errors = { "underline" },
						hints = { "underline" },
						warnings = { "underline" },
						information = { "underline" },
					},
					inlay_hints = {
						background = true,
					},
				},
				indent_blankline = {
					enabled = true,
					colored_indent_levels = false,
				},
				which_key = true,
				nvimtree = true,
				neotree = true,
				harpoon = true,
				flash = true,
				noice = true,
				alpha = true,
				bufferline = true,
			},
		})
		vim.cmd.colorscheme("catppuccin")
	end,
}
