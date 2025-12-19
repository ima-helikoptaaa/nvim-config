return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	cmd = "Neotree",
	keys = {
		{ "<C-n>", "<cmd>Neotree toggle<cr>", desc = "Toggle Neo-tree" },
		{ "<leader>e", "<cmd>Neotree focus<cr>", desc = "Focus Neo-tree" },
		{ "<leader>gg", "<cmd>Neotree left git_status<cr>", desc = "Git Status (Neo-tree)" },
		{ "<leader>bb", "<cmd>Neotree position=right source=buffers action=focus<cr>", desc = "Buffer Explorer" },
		{ "\\", "<cmd>Neotree reveal<cr>", desc = "Reveal in Neo-tree" },
	},
	opts = {
		source_selector = {
			winbar = true,
			statusline = false,
		},
		window = {
			width = 35,
			mappings = {
				["<space>"] = "none",
			},
		},
		filesystem = {
			filtered_items = {
				hide_by_name = {
					"node_modules",
				},
				never_show = {
					".DS_Store",
					"thumbs.db",
				},
			},
			follow_current_file = {
				enabled = true,
			},
		},
	},
}
