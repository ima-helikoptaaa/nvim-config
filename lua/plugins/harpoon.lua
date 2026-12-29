return {
	"ThePrimeagen/harpoon",
	branch = "harpoon2",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"folke/snacks.nvim",
	},
	keys = {
		{
			"<leader>ha",
			function()
				require("harpoon"):list():add()
			end,
			desc = "Harpoon: Add file",
		},
		{
			"<leader>hh",
			function()
				local harpoon = require("harpoon")
				local list = harpoon:list()

				local function build_items()
					local items = {}
					for i, item in ipairs(list.items) do
						items[#items + 1] = {
							idx = i,
							harpoon_idx = i,
							text = item.value,
							file = item.value,
						}
					end
					return items
				end

				Snacks.picker.pick({
					title = "Harpoon",
					items = build_items(),
					format = "file",
					-- dd deletes the selected mark and refreshes the list
					win = {
						input = {
							keys = {
								["dd"] = { "harpoon_remove", mode = "n" },
							},
						},
						list = {
							keys = {
								["dd"] = { "harpoon_remove", mode = "n" },
							},
						},
					},
					actions = {
						harpoon_remove = function(picker, item)
							if not item then return end
							list:remove_at(item.harpoon_idx)
							picker:set_items(build_items())
						end,
					},
				})
			end,
			desc = "Harpoon: Toggle menu",
		},
		{
			"<leader>h1",
			function()
				require("harpoon"):list():select(1)
			end,
			desc = "Harpoon: File 1",
		},
		{
			"<leader>h2",
			function()
				require("harpoon"):list():select(2)
			end,
			desc = "Harpoon: File 2",
		},
		{
			"<leader>h3",
			function()
				require("harpoon"):list():select(3)
			end,
			desc = "Harpoon: File 3",
		},
		{
			"<leader>h4",
			function()
				require("harpoon"):list():select(4)
			end,
			desc = "Harpoon: File 4",
		},
		{
			"<leader>h5",
			function()
				require("harpoon"):list():select(5)
			end,
			desc = "Harpoon: File 5",
		},
		{
			"<leader>h6",
			function()
				require("harpoon"):list():select(6)
			end,
			desc = "Harpoon: File 6",
		},
		{
			"<leader>h7",
			function()
				require("harpoon"):list():select(7)
			end,
			desc = "Harpoon: File 7",
		},
		{
			"<leader>h8",
			function()
				require("harpoon"):list():select(8)
			end,
			desc = "Harpoon: File 8",
		},
		{
			"<leader>h9",
			function()
				require("harpoon"):list():select(9)
			end,
			desc = "Harpoon: File 9",
		},
		{
			"<leader>hp",
			function()
				require("harpoon"):list():prev()
			end,
			desc = "Harpoon: Previous",
		},
		{
			"<leader>hn",
			function()
				require("harpoon"):list():next()
			end,
			desc = "Harpoon: Next",
		},
		{
			"<leader>hx",
			function()
				require("harpoon"):list():clear()
			end,
			desc = "Harpoon: Clear all",
		},
	},
	config = function()
		require("harpoon"):setup()
	end,
}
