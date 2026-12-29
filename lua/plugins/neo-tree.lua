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
		{ "<leader>gt", "<cmd>Neotree left git_status<cr>", desc = "Git Tree (Neo-tree)" },
		{ "<leader>bb", "<cmd>Neotree position=right source=buffers action=focus<cr>", desc = "Buffer Explorer" },
		{ "\\", "<cmd>Neotree reveal<cr>", desc = "Reveal in Neo-tree" },
	},
	opts = {
		source_selector = {
			winbar = true,
			statusline = false,
		},
		event_handlers = {
			{
				event = "file_renamed",
				handler = function(data)
					Snacks.rename.on_rename_file(data.source, data.destination)
				end,
			},
			{
				event = "file_moved",
				handler = function(data)
					Snacks.rename.on_rename_file(data.source, data.destination)
				end,
			},
		},
		window = {
			width = 35,
			mappings = {
				["<space>"] = "none",
			},
		},
		filesystem = {
			filtered_items = {
				visible = true,
				hide_dotfiles = false,
				hide_gitignore = false,
				hide_by_name = {
					"node_modules",
				},
				never_show = {
					".DS_Store",
					"thumbs.db",
					".ipynb_checkpoints",
				},
				never_show_by_pattern = {
					"*.ipynb_checkpoints",
				},
			},
			follow_current_file = {
				enabled = true,
			},
		},
	},
}
