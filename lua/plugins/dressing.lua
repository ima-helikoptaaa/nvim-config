return {
	"stevearc/dressing.nvim",
	event = "VeryLazy",
	opts = {
		input = {
			border = "rounded",
			prefer_width = 40,
		},
		select = {
			backend = { "telescope", "builtin" },
		},
	},
}
