return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main", -- new rewritten branch (requires tree-sitter CLI to build parsers)
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ensure_installed = {
			"python", "markdown", "markdown_inline", "javascript", "typescript",
			"tsx", "go", "rust", "lua", "vim", "vimdoc", "query", "bash",
			"json", "yaml", "html", "css", "toml", "regex", "comment", "jsdoc", "diff",
			"cuda", "cpp",
		}

		require("nvim-treesitter").setup()

		-- Install any missing parsers (async on the main branch)
		require("nvim-treesitter").install(ensure_installed)

		-- The main branch no longer wires highlight/indent/folding automatically —
		-- we enable them per-buffer via FileType.
		local ts_filetypes = {}
		for _, lang in ipairs(ensure_installed) do
			-- Map parser name -> filetype(s) that use it
			local fts = vim.treesitter.language.get_filetypes(lang)
			for _, ft in ipairs(fts) do
				ts_filetypes[ft] = true
			end
		end

		vim.api.nvim_create_autocmd("FileType", {
			pattern = vim.tbl_keys(ts_filetypes),
			callback = function(args)
				local ft = vim.bo[args.buf].filetype
				local lang = vim.treesitter.language.get_lang(ft)
				-- Only start if a parser is actually available (auto-install is async)
				if not lang or not vim.treesitter.language.add(lang) then
					return
				end

				-- Highlighting
				pcall(vim.treesitter.start, args.buf)

				-- Indentation (skip python, matching the old config)
				if ft ~= "python" then
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
