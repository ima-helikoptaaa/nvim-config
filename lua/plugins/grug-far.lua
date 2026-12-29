return {
	"MagicDuck/grug-far.nvim",
	keys = {
		{ "<leader>sr", function() require("grug-far").open() end, desc = "Search & Replace (project)" },
		{ "<leader>sw", function() require("grug-far").open({ prefills = { search = vim.fn.expand("<cword>") } }) end, desc = "Search Current Word" },
		{ "<leader>sw", mode = "v", function() require("grug-far").with_visual_selection() end, desc = "Search Selection" },
		{ "<leader>sp", function() require("grug-far").open({ prefills = { paths = vim.fn.expand("%") } }) end, desc = "Search in Current File" },
	},
	config = function()
		require("grug-far").setup({})
	end,
}
