return {
	"mrcjkb/rustaceanvim",
	version = "^5",
	ft = { "rust" },
	init = function()
		vim.g.rustaceanvim = {
			tools = {
				float_win_config = { auto_focus = true },
			},
			server = {
				settings = {
					["rust-analyzer"] = {
						check = { command = "clippy" },
						cargo = { allFeatures = true },
						procMacro = { enable = true },
					},
				},
			},
		}
	end,
}
