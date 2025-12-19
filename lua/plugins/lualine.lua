return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = function()
		local function lsp_client()
			local buf_clients = vim.lsp.get_clients({ bufnr = 0 })
			if #buf_clients == 0 then
				return ""
			end

			local buf_client_names = {}
			for _, client in pairs(buf_clients) do
				if client.name ~= "null-ls" and client.name ~= "copilot" then
					table.insert(buf_client_names, client.name)
				end
			end

			return #buf_client_names > 0 and "[" .. table.concat(buf_client_names, ", ") .. "]" or ""
		end

		local function recording_status()
			local reg = vim.fn.reg_recording()
			return reg ~= "" and "recording @" .. reg or ""
		end

		local function search_count()
			if vim.v.hlsearch == 0 then
				return ""
			end
			local ok, result = pcall(vim.fn.searchcount, { maxcount = 999, timeout = 500 })
			if not ok or result.current == 0 then
				return ""
			end
			return string.format("[%d/%d]", result.current, result.total)
		end

		return {
			options = {
				theme = "catppuccin",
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
					{ recording_status, color = { fg = "#ff9e64", gui = "bold" } },
					{ search_count, color = { fg = "#7aa2f7" } },
				},
				lualine_x = {
					{ lsp_client, icon = "", color = { fg = "#a9b1d6" } },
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
			extensions = { "neo-tree", "quickfix", "toggleterm", "trouble", "diffview" },
		}
	end,
}
