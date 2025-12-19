return {
	"sindrets/diffview.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles", "DiffviewFileHistory" },
	keys = {
		{ "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Open Diffview" },
		{ "<leader>gc", "<cmd>DiffviewClose<cr>", desc = "Close Diffview" },
		{ "<leader>gh", "<cmd>DiffviewFileHistory<cr>", desc = "File History" },
		{ "<leader>gH", "<cmd>DiffviewFileHistory %<cr>", desc = "Current File History" },
		{ "<leader>gf", "<cmd>DiffviewToggleFiles<cr>", desc = "Toggle Files Panel" },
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
				-- Default mappings are good, but you can customize here
				{ "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview" } },
				{ "n", "<leader>e", "<cmd>DiffviewToggleFiles<cr>", { desc = "Toggle files panel" } },
			},
			file_panel = {
				{ "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview" } },
				{ "n", "j", "<cmd>lua require('diffview').next_entry()<cr>", { desc = "Next entry" } },
				{ "n", "k", "<cmd>lua require('diffview').prev_entry()<cr>", { desc = "Previous entry" } },
				{ "n", "<cr>", "<cmd>lua require('diffview').select_entry()<cr>", { desc = "Open entry" } },
				{ "n", "o", "<cmd>lua require('diffview').select_entry()<cr>", { desc = "Open entry" } },
				{ "n", "R", "<cmd>lua require('diffview').refresh_files()<cr>", { desc = "Refresh files" } },
				{ "n", "<leader>e", "<cmd>DiffviewToggleFiles<cr>", { desc = "Toggle files panel" } },
			},
			file_history_panel = {
				{ "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview" } },
				{ "n", "o", "<cmd>lua require('diffview').select_entry()<cr>", { desc = "Open entry" } },
				{ "n", "<cr>", "<cmd>lua require('diffview').select_entry()<cr>", { desc = "Open entry" } },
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
