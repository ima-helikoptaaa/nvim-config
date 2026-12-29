return {
	{
		"nvim-neotest/neotest",
		dependencies = {
			"nvim-neotest/nvim-nio",
			"nvim-lua/plenary.nvim",
			"antoinemadec/FixCursorHold.nvim",
			"nvim-treesitter/nvim-treesitter",
			"nvim-neotest/neotest-python",
		},
		keys = {
			{ "<leader>Tt", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Run File Tests" },
			{ "<leader>Tn", function() require("neotest").run.run() end, desc = "Run Nearest Test" },
			{ "<leader>Td", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "Debug Nearest Test" },
			{ "<leader>Tl", function() require("neotest").run.run_last() end, desc = "Run Last Test" },
			{ "<leader>Ts", function() require("neotest").summary.toggle() end, desc = "Toggle Test Summary" },
			{ "<leader>To", function() require("neotest").output.open({ enter = true }) end, desc = "Test Output" },
			{ "<leader>TP", function() require("neotest").output_panel.toggle() end, desc = "Test Output Panel" },
			{ "<leader>Tw", function() require("neotest").watch.toggle(vim.fn.expand("%")) end, desc = "Watch Tests" },
			{ "<leader>Tx", function() require("neotest").run.stop() end, desc = "Stop Tests" },
			{ "<leader>Ta", function() require("neotest").run.attach() end, desc = "Attach to Test" },
		},
		config = function()
			local adapters = {}
			local ok, neotest_python = pcall(require, "neotest-python")
			if ok then
				table.insert(adapters, neotest_python({ dap = { justMyCode = false } }))
			end
			require("neotest").setup({
				adapters = adapters,
				status = { signs = true, virtual_text = true },
				output_panel = { enabled = true },
				diagnostic = { enabled = true },
			})
		end,
	},
}
