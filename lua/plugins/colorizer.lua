return {
	"NvChad/nvim-colorizer.lua",
	event = { "BufReadPost", "BufNewFile" },
	keys = {
		{ "<leader>tc", "<cmd>ColorizerToggle<cr>", desc = "Toggle Colorizer" },
	},
	opts = {
		user_default_options = {
			tailwind = true,
		},
	},
}
