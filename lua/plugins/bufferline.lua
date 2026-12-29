return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = "nvim-tree/nvim-web-devicons",
	event = "VeryLazy",
	keys = {
		{ "<Tab>", "<cmd>BufferLineCycleNext<cr>", desc = "Next Buffer" },
		{ "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous Buffer" },
		{ "<leader>bd", "<cmd>bdelete<cr>", desc = "Delete Buffer" },
		{ "<leader>bp", "<cmd>BufferLinePick<cr>", desc = "Pick Buffer" },
		{ "<leader>bx", "<cmd>BufferLinePickClose<cr>", desc = "Pick & Close Buffer" },
		{ "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close Other Buffers" },
		{ "<leader>bh", "<cmd>BufferLineCloseLeft<cr>", desc = "Close Buffers to Left" },
		{ "<leader>bl", "<cmd>BufferLineCloseRight<cr>", desc = "Close Buffers to Right" },
	},
	opts = {
		options = {
			diagnostics = "nvim_lsp",
			diagnostics_indicator = function(count, level)
				local icon = level:match("error") and " " or " "
				return " " .. icon .. count
			end,
			offsets = {
				{
					filetype = "neo-tree",
					text = "File Explorer",
					text_align = "center",
					separator = true,
				},
			},
			separator_style = "thin",
			always_show_bufferline = true,
			sort_by = "insert_after_current",
		},
	},
}
