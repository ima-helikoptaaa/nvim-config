return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "modern",
		spec = {
			{ "<leader>f", group = "Find (Telescope)" },
			{ "<leader>g", group = "Git" },
			{ "<leader>x", group = "Trouble/Diagnostics" },
			{ "<leader>l", group = "LSP" },
			{ "<leader>b", group = "Buffers" },
			{ "<leader>t", group = "Terminal/Toggle" },
			{ "<leader>n", group = "Notifications/Noice" },
			{ "<leader>c", group = "Code" },
			{ "<leader>h", group = "Hunk" },
			{ "[", group = "Previous" },
			{ "]", group = "Next" },
			{ "g", group = "Goto" },
		},
	},
}
