return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"igorlfs/nvim-dap-view",
			"rcarriga/nvim-dap-virtual-text",
		},
		keys = {
			{ "<leader>Db", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint" },
			{ "<leader>DB", function()
				require("dap").set_breakpoint(vim.fn.input("Break condition: "))
			end, desc = "Conditional Breakpoint" },
			{ "<leader>Dl", function()
				require("dap").set_breakpoint(nil, nil, vim.fn.input("Log message: "))
			end, desc = "Logpoint" },
			{ "<leader>Dc", function() require("dap").continue() end, desc = "Continue" },
			{ "<leader>Di", function() require("dap").step_into() end, desc = "Step Into" },
			{ "<leader>Do", function() require("dap").step_over() end, desc = "Step Over" },
			{ "<leader>DO", function() require("dap").step_out() end, desc = "Step Out" },
			{ "<leader>Dr", function() require("dap").repl.open() end, desc = "Open REPL" },
			{ "<leader>Dt", function() require("dap-view").toggle() end, desc = "Toggle DAP View" },
			{ "<leader>Dq", function() require("dap").terminate() end, desc = "Terminate" },
			{ "<leader>Du", function() require("dap").up() end, desc = "Up Stack" },
			{ "<leader>Dd", function() require("dap").down() end, desc = "Down Stack" },
			{ "<leader>DR", function() require("dap").run_last() end, desc = "Run Last" },
		},
		config = function()
			local dap = require("dap")

			-- Python (debugpy)
			dap.adapters.debugpy = {
				type = "executable",
				command = vim.g.python3_host_prog or "python3",
				args = { "-m", "debugpy.adapter" },
			}
			local function python_path()
				local venv = vim.fn.getcwd() .. "/.venv"
				if vim.fn.isdirectory(venv) == 1 then
					return venv .. "/bin/python"
				end
				local alt = vim.fn.getcwd() .. "/venv"
				if vim.fn.isdirectory(alt) == 1 then
					return alt .. "/bin/python"
				end
				if vim.env.VIRTUAL_ENV then
					return vim.env.VIRTUAL_ENV .. "/bin/python"
				end
				return vim.g.python3_host_prog or "python3"
			end
			dap.configurations.python = {
				{
					type = "debugpy",
					request = "launch",
					name = "Launch file",
					program = "${file}",
					pythonPath = python_path,
				},
				{
					type = "debugpy",
					request = "attach",
					name = "Attach remote",
					connect = function()
						return { host = "127.0.0.1", port = tonumber(vim.fn.input("Port: ")) }
					end,
				},
			}

			require("dap-view").setup()
			require("nvim-dap-virtual-text").setup({
				all_frames = true,
				highlight_changed_variables = true,
				commented = true,
			})

			-- Auto-open dap-view on stop
			dap.listeners.after.event_stopped["dap-view"] = function()
				require("dap-view").open()
			end
		end,
	},
}
