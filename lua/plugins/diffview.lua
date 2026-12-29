return {
	"sindrets/diffview.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles", "DiffviewFileHistory" },
	keys = {
		{ "<leader>gdo", "<cmd>DiffviewOpen<cr>", desc = "Diffview: Open" },
		{ "<leader>gdc", "<cmd>DiffviewClose<cr>", desc = "Diffview: Close" },
		{ "<leader>gdh", "<cmd>DiffviewFileHistory<cr>", desc = "Diffview: File History" },
		{ "<leader>gdH", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview: Current File History" },
		{ "<leader>gdt", "<cmd>DiffviewToggleFiles<cr>", desc = "Diffview: Toggle Files Panel" },
	},
	opts = {
		enhanced_diff_hl = true,
		use_icons = true,
		icons = {
			folder_closed = "",
			folder_open = "",
		},
		signs = {
			fold_closed = "",
			fold_open = "",
			done = "✓",
		},
		view = {
			default = {
				layout = "diff2_horizontal",
			},
			merge_tool = {
				layout = "diff3_horizontal",
			},
			file_history = {
				layout = "diff2_horizontal",
			},
		},
		file_panel = {
			listing_style = "tree",
			tree_options = {
				flatten_dirs = true,
				folder_statuses = "only_folded",
			},
			win_config = {
				position = "left",
				width = 35,
			},
		},
		file_history_panel = {
			log_options = {
				git = {
					single_file = {
						diff_merges = "combined",
					},
					multi_file = {
						diff_merges = "first-parent",
					},
				},
			},
			win_config = {
				position = "bottom",
				height = 16,
			},
		},
		commit_log_panel = {
			win_config = {
				position = "bottom",
				height = 16,
			},
		},
		keymaps = {
			disable_defaults = false,
			view = {
				{ "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview" } },
				{ "n", "<leader>e", "<cmd>DiffviewToggleFiles<cr>", { desc = "Toggle files panel" } },
				{ "n", "<leader>gg", "<cmd>DiffviewClose<cr><cmd>Neogit<cr>", { desc = "Open Neogit" } },
			},
			file_panel = {
				{ "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview" } },
				{ "n", "<leader>e", "<cmd>DiffviewToggleFiles<cr>", { desc = "Toggle files panel" } },
				{ "n", "<leader>gg", "<cmd>DiffviewClose<cr><cmd>Neogit<cr>", { desc = "Open Neogit" } },
			},
			file_history_panel = {
				{ "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview" } },
				{ "n", "<leader>gg", "<cmd>DiffviewClose<cr><cmd>Neogit<cr>", { desc = "Open Neogit" } },
			},
		},
		hooks = {
			diff_buf_read = function()
				-- Change local options in diff buffers
				vim.opt_local.wrap = false
				vim.opt_local.list = false
				vim.opt_local.colorcolumn = ""
			end,
		},
	},
}
