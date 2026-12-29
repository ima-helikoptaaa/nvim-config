return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons", "catppuccin/nvim" },
	event = "VeryLazy",
	config = function()
		local function lsp_client()
			local buf_clients = vim.lsp.get_clients({ bufnr = 0 })
			if #buf_clients == 0 then
				return ""
			end

			local buf_client_names = {}
			for _, client in pairs(buf_clients) do
				table.insert(buf_client_names, client.name)
			end

			return #buf_client_names > 0 and "[" .. table.concat(buf_client_names, ", ") .. "]" or ""
		end

		local function recording_status()
			local reg = vim.fn.reg_recording()
			return reg ~= "" and "recording @" .. reg or ""
		end

		require("lualine").setup({
			options = {
				theme = "catppuccin-nvim", -- follows the active flavour (renamed upstream)
				globalstatus = true,
			},
			sections = {
				lualine_a = {
					{
						"mode",
						fmt = function(str)
							return str:sub(1, 1)
						end,
					},
				},
				lualine_b = { "branch", "diff" },
				lualine_c = {
					"diagnostics",
					{ "filename", path = 1, color = { gui = "bold" } },
					{ recording_status, color = { fg = "#fab387", gui = "bold" } },
					{
						function()
							local name = vim.api.nvim_buf_get_name(0)
							if not name:match("%.ipynb$") then
								return ""
							end
							local ok, kernels = pcall(vim.fn.MoltenStatusLineKernels)
							if not ok or kernels == "" then
								return "  no kernel"
							end
							return "  " .. kernels
						end,
						cond = function()
							return vim.api.nvim_buf_get_name(0):match("%.ipynb$") ~= nil
						end,
						color = function()
							local ok, k = pcall(vim.fn.MoltenStatusLineKernels)
							if ok and k ~= "" then
								return { fg = "#a6e3a1" }
							end
							return { fg = "#f38ba8" }
						end,
					},
				},
				lualine_x = {
					{ lsp_client, icon = "", color = { fg = "#cdd6f4" } },
					{
						"encoding",
						cond = function()
							return vim.bo.fileencoding ~= "utf-8"
						end,
					},
					{
						"fileformat",
						symbols = { unix = "LF", dos = "CRLF", mac = "CR" },
						cond = function()
							return vim.bo.fileformat ~= "unix"
						end,
					},
					"filetype",
				},
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
			extensions = { "neo-tree", "quickfix", "trouble" },
		})
	end,
}
