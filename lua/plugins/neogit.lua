return {
	"NeogitOrg/neogit",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"sindrets/diffview.nvim",
		"folke/snacks.nvim",
	},
	cmd = "Neogit",
	keys = {
		{ "<leader>gg", "<cmd>Neogit<cr>", desc = "Open Neogit" },
		{ "<leader>gc", "<cmd>Neogit commit<cr>", desc = "Neogit Commit" },
		{ "<leader>gp", "<cmd>Neogit push<cr>", desc = "Neogit Push" },
		{ "<leader>gP", "<cmd>Neogit pull<cr>", desc = "Neogit Pull" },
	},
	opts = {
		-- Use diffview for diffs and snacks for the picker
		integrations = {
			diffview = true,
			snacks = true,
		},
		-- Configure commit editor
		commit_editor = {
			kind = "split",
		},
		-- Configure popup options
		popup = {
			kind = "split",
		},
		-- Signs in the gutter
		signs = {
			section = { ">", "v" },
			item = { ">", "v" },
			hunk = { ">", "v" },
		},
	},
}
