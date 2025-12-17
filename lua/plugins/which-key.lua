return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	config = function()
		local wk = require("which-key")
		wk.setup({
			preset = "modern",
			plugins = {
				marks = true,
				registers = true,
				spelling = {
					enabled = true,
					suggestions = 20,
				},
			},
			win = {
				border = "rounded",
				padding = { 1, 2 },
			},
			layout = {
				height = { min = 4, max = 25 },
				width = { min = 20, max = 50 },
				spacing = 3,
				align = "left",
			},
			show_help = true,
			show_keys = true,
		})

		-- Register key groups for better organization
		wk.add({
			{ "<leader>f", group = "Find (Telescope)" },
			{ "<leader>h", group = "Git Hunks" },
			{ "<leader>g", group = "Git" },
			{ "<leader>x", group = "Trouble/Diagnostics" },
			{ "<leader>l", group = "LSP" },
			{ "<leader>b", group = "Buffers" },
			{ "<leader>w", group = "Windows" },
			{ "<leader>t", group = "Terminal/Toggle" },
			{ "<leader>s", group = "Search/Sessions" },
			{ "<leader>d", group = "Debug" },
			{ "<leader>c", group = "Code" },
		})
	end,
}
