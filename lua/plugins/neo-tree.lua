return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	lazy = false,
	keys = {
		{ "<C-n>", ":Neotree toggle<CR>", desc = "Toggle Neo-tree", silent = true },
		{ "<leader>e", ":Neotree focus<CR>", desc = "Focus Neo-tree", silent = true },
	},
	config = function()
		require("neo-tree").setup({
			close_if_last_window = true,
			popup_border_style = "rounded",
			enable_git_status = true,
			enable_diagnostics = true,

			-- Sources available
			sources = { "filesystem", "buffers", "git_status" },

			-- Don't open neo-tree over these buffer types
			open_files_do_not_replace_types = { "terminal", "trouble", "qf" },

			default_component_configs = {
				indent = {
					with_expanders = true, -- show indent markers with expanders
					expander_collapsed = "",
					expander_expanded = "",
					expander_highlight = "NeoTreeExpander",
				},
				git_status = {
					symbols = {
						-- Change symbols if you prefer
						added = "✚",
						modified = "",
						deleted = "✖",
						renamed = "󰁕",
						untracked = "",
						ignored = "",
						unstaged = "󰄱",
						staged = "",
						conflict = "",
					},
				},
			},

			window = {
				position = "left",
				width = 30,
				mappings = {
					["<space>"] = "none", -- disable space to avoid conflicts
					["l"] = "open",
					["h"] = "close_node",
					["P"] = { "toggle_preview", config = { use_float = false } },
				},
			},

			filesystem = {
				follow_current_file = {
					enabled = true, -- Auto-expand to current file
				},
				use_libuv_file_watcher = true, -- Auto-refresh on file changes
				hijack_netrw_behavior = "open_default",
				filtered_items = {
					hide_dotfiles = false,
					hide_gitignored = false,
					hide_by_name = {
						"node_modules",
					},
					never_show = {
						".DS_Store",
						"thumbs.db",
					},
				},
			},

			buffers = {
				follow_current_file = {
					enabled = true,
				},
			},
		})
	end,
}
