return {
	{
		"williamboman/mason.nvim",
		cmd = "Mason",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		event = "BufReadPre",
		config = function()
			require("mason-tool-installer").setup({
				ensure_installed = {
					-- LSP servers
				"lua_ls", "ts_ls", "gopls", "pyright",
				"ruff", "marksman", "bashls", "jsonls", "yamlls",
				-- Formatters
				"stylua", "prettier", "isort", "black", "shfmt",
				-- Linters
				"eslint",
				},
				auto_update = true,
			})
		end,
	},
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
				{ path = "snacks.nvim", words = { "Snacks" } },
			},
		},
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = { "saghen/blink.cmp" },
		event = "BufReadPre",
		config = function()
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			vim.diagnostic.config({
				virtual_text = { current_line = true, spacing = 4 },
				severity_sort = true,
				update_in_insert = false,
			})

			vim.lsp.config.lua_ls = {
				capabilities = capabilities,
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
						workspace = { checkThirdParty = false },
					},
				},
			}

			vim.lsp.config.ts_ls = {
				capabilities = capabilities,
			}

			vim.lsp.config.gopls = {
				capabilities = capabilities,
				settings = {
					gopls = {
						gofumpt = true,
						staticcheck = true,
						analyses = {
							unusedparams = true,
							unusedwrite = true,
							nilness = true,
						},
					},
				},
			}

			vim.lsp.config.pyright = {
				capabilities = capabilities,
				before_init = function(_, config)
					local venv_path = vim.fn.getcwd() .. "/.venv"
					local alt_venv_path = vim.fn.getcwd() .. "/venv"
					local env_python = vim.env.VIRTUAL_ENV
					local conda_prefix = vim.env.CONDA_PREFIX

					if env_python then
						config.settings.python.pythonPath = env_python .. "/bin/python"
					elseif conda_prefix then
						config.settings.python.pythonPath = conda_prefix .. "/bin/python"
					elseif vim.fn.isdirectory(venv_path) == 1 then
						config.settings.python.pythonPath = venv_path .. "/bin/python"
					elseif vim.fn.isdirectory(alt_venv_path) == 1 then
						config.settings.python.pythonPath = alt_venv_path .. "/bin/python"
					end
				end,
				settings = {
					python = {
						pythonPath = "python",
						analysis = {
							autoSearchPaths = true,
							useLibraryCodeForTypes = true,
							diagnosticMode = "workspace",
						},
					},
				},
			}

		vim.lsp.config.ruff = {
			capabilities = capabilities,
		}

			vim.lsp.config.marksman = { capabilities = capabilities }
			vim.lsp.config.bashls = { capabilities = capabilities }

			-- CUDA: point clangd at the CUDA toolkit. On macOS there is no
			-- toolkit; use the headers in ~/.local/cuda-headers (synced from the box).
			local cuda_path = vim.env.CUDA_PATH
				or (vim.loop.os_uname().sysname == "Darwin" and vim.fn.expand("~/.local/cuda-headers"))
				or "/usr/local/cuda"
			vim.lsp.config.clangd = {
				capabilities = capabilities,
				cmd = {
					"clangd",
					"--background-index",
					"--header-insertion=never",
					"--cuda-path=" .. cuda_path,
					"--cuda-gpu-arch=sm_120",
				},
			}
			vim.lsp.config.jsonls = { capabilities = capabilities }
			vim.lsp.config.yamlls = { capabilities = capabilities }

			vim.lsp.enable({
				"lua_ls", "ts_ls", "gopls", "pyright",
				"ruff", "marksman", "bashls", "jsonls", "yamlls",
				"clangd",
			})

			vim.api.nvim_create_user_command("LspRestart", function(info)
				local filter = info.args ~= "" and { name = info.args } or { bufnr = 0 }
				for _, client in ipairs(vim.lsp.get_clients(filter)) do
					client:stop()
				end
				vim.defer_fn(function() vim.cmd("edit") end, 200)
			end, { nargs = "?", desc = "Restart LSP clients" })

			vim.api.nvim_create_user_command("LspInfo", function()
				vim.cmd("checkhealth vim.lsp")
			end, { desc = "Show LSP info" })

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(event)
					local opts = { buffer = event.buf }
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
					vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
					vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
					vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
					vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
					vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
					vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
					vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
					vim.keymap.set("n", "<leader>lR", "<cmd>LspRestart<cr>", { buffer = event.buf, desc = "Restart LSP" })
					vim.keymap.set("n", "<leader>li", "<cmd>LspInfo<cr>", { buffer = event.buf, desc = "LSP Info" })
					vim.keymap.set("n", "<leader>lh", function()
						vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
					end, { buffer = event.buf, desc = "Toggle Inlay Hints" })
				end,
			})
		end,
	},
}
