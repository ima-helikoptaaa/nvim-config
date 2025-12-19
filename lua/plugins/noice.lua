return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = {
		"MunifTanjim/nui.nvim",
		"rcarriga/nvim-notify",
	},
	keys = {
		{ "<leader>nl", "<cmd>Noice last<cr>", desc = "Noice Last Message" },
		{ "<leader>nh", "<cmd>Noice history<cr>", desc = "Noice History" },
		{ "<leader>na", "<cmd>Noice all<cr>", desc = "Noice All" },
		{ "<leader>nd", "<cmd>Noice dismiss<cr>", desc = "Dismiss All" },
	},
	opts = {
		lsp = {
			override = {
				["vim.lsp.util.convert_input_to_markdown_lines"] = true,
				["vim.lsp.util.stylize_markdown"] = true,
				["cmp.entry.get_documentation"] = true,
			},
		},
		presets = {
			bottom_search = true,
			command_palette = true,
			long_message_to_split = true,
			lsp_doc_border = true,
		},
		routes = {
			{
				filter = {
					event = "msg_show",
					kind = "",
					find = "written",
				},
				opts = { skip = true },
			},
		},
	},
}
