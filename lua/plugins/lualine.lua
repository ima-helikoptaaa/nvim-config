return {
	"nvim-lualine/lualine.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		-- Custom components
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

			if #buf_client_names > 0 then
				return "[" .. table.concat(buf_client_names, ", ") .. "]"
			end
			return ""
		end

		local function recording_status()
			local reg = vim.fn.reg_recording()
			if reg == "" then
				return ""
			end
			return "recording @" .. reg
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

		require("lualine").setup({
			options = {
				theme = "catppuccin",
				section_separators = { left = "", right = "" },
				component_separators = { left = "", right = "" },
				globalstatus = true,
				disabled_filetypes = {
					statusline = { "alpha", "dashboard" },
					winbar = {},
				},
				refresh = {
					statusline = 100,
					tabline = 100,
					winbar = 100,
				},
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
				lualine_b = {
					{
						"branch",
						icon = "",
					},
					{
						"diff",
						symbols = { added = " ", modified = " ", removed = " " },
						colored = true,
					},
				},
				lualine_c = {
					{
						"diagnostics",
						sources = { "nvim_lsp", "nvim_diagnostic" },
						symbols = { error = " ", warn = " ", info = " ", hint = " " },
						colored = true,
						update_in_insert = false,
					},
					{
						"filename",
						path = 1, -- 0 = just filename, 1 = relative path, 2 = absolute path
						symbols = {
							modified = "[+]",
							readonly = "[-]",
							unnamed = "[No Name]",
							newfile = "[New]",
						},
						color = { gui = "bold" },
					},
					{
						recording_status,
						color = { fg = "#ff9e64", gui = "bold" },
					},
					{
						search_count,
						color = { fg = "#7aa2f7" },
					},
				},
				lualine_x = {
					{
						lsp_client,
						icon = "",
						color = { fg = "#a9b1d6" },
					},
					{
						"encoding",
						cond = function()
							return vim.bo.fileencoding ~= "utf-8"
						end,
					},
					{
						"fileformat",
						symbols = {
							unix = "LF",
							dos = "CRLF",
							mac = "CR",
						},
						cond = function()
							return vim.bo.fileformat ~= "unix"
						end,
					},
					{
						"filetype",
						colored = true,
						icon_only = false,
					},
				},
				lualine_y = {
					{
						"progress",
						separator = " ",
						padding = { left = 1, right = 1 },
					},
				},
				lualine_z = {
					{
						"location",
						padding = { left = 1, right = 1 },
					},
				},
			},
			inactive_sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = { "filename" },
				lualine_x = { "location" },
				lualine_y = {},
				lualine_z = {},
			},
			tabline = {},
			extensions = {
				"neo-tree",
				"quickfix",
				"nvim-dap-ui",
				"toggleterm",
				"trouble",
			},
		})
	end,
}
