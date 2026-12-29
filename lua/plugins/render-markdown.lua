return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown" },
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	opts = {
		-- Don't render on .ipynb notebooks — molten's custom UI handles those
		ignore = function(buf)
			return vim.api.nvim_buf_get_name(buf):match("%.ipynb$") ~= nil
		end,
		-- Keep code fences visible (molten-friendly)
		anti_conceal = { enabled = true },
	},
	config = function(_, opts)
		require("render-markdown").setup(opts)
		-- Enable conceal for markdown rendering
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "markdown",
			callback = function(args)
				local bufname = vim.api.nvim_buf_get_name(args.buf)
				if bufname:match("%.ipynb$") then
					return -- molten handles notebooks
				end
				vim.wo.conceallevel = 2
				vim.wo.concealcursor = "n"
			end,
		})
	end,
}
