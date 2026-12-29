return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	keys = {
		-- Float terminal (quick scratch)
		{
			"<C-\\>",
			function()
				Snacks.terminal.toggle(nil, { win = { position = "float" } })
			end,
			mode = { "n", "t" },
			desc = "Toggle Float Terminal",
		},
		{
			"<leader>tf",
			function()
				Snacks.terminal.toggle(nil, { win = { position = "float" } })
			end,
			desc = "Toggle Float Terminal",
		},
		-- Bottom terminals — use 1<leader>th / 2<leader>th for terminal 1 / 2
		-- or the explicit keys below
		{
			"<leader>th",
			function()
				Snacks.terminal.toggle(nil, { win = { position = "bottom" } })
			end,
			desc = "Toggle Bottom Terminal (count: 1<leader>th, 2<leader>th …)",
		},
		-- Explicit keys for two named bottom terminals side-by-side workflow
		{
			"<leader>t1",
			function()
				Snacks.terminal.toggle(nil, { count = 1, win = { position = "bottom" } })
			end,
			desc = "Toggle Bottom Terminal 1",
		},
		{
			"<leader>t2",
			function()
				Snacks.terminal.toggle(nil, { count = 2, win = { position = "bottom" } })
			end,
			desc = "Toggle Bottom Terminal 2",
		},
		-- Vertical split terminal
		{
			"<leader>tv",
			function()
				Snacks.terminal.toggle(nil, { win = { position = "right" } })
			end,
			desc = "Toggle Vertical Terminal",
		},
		-- Git browse (open file/line in browser)
		{
			"<leader>gB",
			function() Snacks.gitbrowse.open() end,
			desc = "Open in Browser (Git)",
		},
		{
			"<leader>gB",
			function() Snacks.gitbrowse.open() end,
			mode = "v",
			desc = "Open Selection in Browser (Git)",
		},

		-- Picker: files & search (replaces telescope <leader>f*)
		{ "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
		{ "<leader>fF", function() Snacks.picker.files({ hidden = true, ignored = true }) end, desc = "Find All Files (including hidden)" },
		{ "<leader>fg", function() Snacks.picker.grep() end, desc = "Live Grep" },
		{ "<leader>fG", function() Snacks.picker.grep({ hidden = true, ignored = true }) end, desc = "Live Grep (including hidden)" },
		{
			"<leader>fD",
			function()
				Snacks.picker.grep({
					title = "Live Grep in Directory",
					dirs = { vim.fn.input("Directory: ", vim.fn.getcwd() .. "/", "dir") },
				})
			end,
			desc = "Live Grep in Directory",
		},
		{ "<leader>fw", function() Snacks.picker.grep_word() end, mode = { "n", "x" }, desc = "Grep Word/Selection" },
		{ "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
		{ "<leader>fh", function() Snacks.picker.help() end, desc = "Help Tags" },
		{ "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent Files" },
		{ "<leader>fc", function() Snacks.picker.commands() end, desc = "Commands" },
		{ "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
		{ "<leader>fd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
		{ "<leader>fs", function() Snacks.picker.lsp_symbols() end, desc = "Document Symbols" },
		{ "<leader>fS", function() Snacks.picker.lsp_workspace_symbols() end, desc = "Workspace Symbols" },
		{ "<leader>f/", function() Snacks.picker.lines() end, desc = "Fuzzy Find in Buffer" },
		{ "<leader>fR", function() Snacks.picker.resume() end, desc = "Resume Last Picker" },

		-- Picker: git (replaces telescope git pickers)
		{ "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git Status" },
		{ "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git Commits (log)" },
		{ "<leader>gb", function() Snacks.picker.git_branches() end, desc = "Git Branches" },
		{ "<leader>gf", function() Snacks.picker.git_files() end, desc = "Git Files" },
		{ "<leader>gL", function() Snacks.picker.git_log_file() end, desc = "Git Buffer Commits" },
	},
	opts = {
		terminal = {
			enabled = true,
			win = {
				-- Window navigation from terminal mode (mirrors old toggleterm behaviour)
				keys = {
					nav_h = { "<C-h>", function() vim.cmd("wincmd h") end, mode = "t", desc = "Go to left window" },
					nav_j = { "<C-j>", function() vim.cmd("wincmd j") end, mode = "t", desc = "Go to lower window" },
					nav_k = { "<C-k>", function() vim.cmd("wincmd k") end, mode = "t", desc = "Go to upper window" },
					nav_l = { "<C-l>", function() vim.cmd("wincmd l") end, mode = "t", desc = "Go to right window" },
				},
			},
		},
		bigfile = { enabled = true },
		quickfile = { enabled = true },
		statuscolumn = { enabled = false },
		-- Replaces nvim-notify
		notifier = {
			enabled = true,
			timeout = 3000,
			width = { min = 10, max = 0.4 },
			style = "compact",
		},
		-- Replaces mini.animate scroll
		scroll = { enabled = true },
		-- Replaces indent-blankline
		indent = {
			enabled = true,
			indent = { char = "│" },
			scope = { char = "│" },
			chunk = { enabled = false },
		},
		-- Highlights word under cursor (replaces LSP document highlight)
		words = { enabled = true },
		-- Replaces dressing.nvim + telescope-ui-select for vim.ui.input / vim.ui.select
		input = { enabled = true },
		-- Open file/branch/commit in browser (GitHub/GitLab/Bitbucket)
		gitbrowse = { enabled = true },
		-- LSP-aware file rename (notifies LSP clients on rename)
		rename = { enabled = true },
		-- Fuzzy finder (replaces telescope + telescope-fzf-native)
		picker = {
			enabled = true,
			prompt = "   ",
			layout = { preset = "telescope" }, -- prompt on top, preview on the right
			formatters = { file = { truncate = 80 } },
			exclude = {
				"node_modules",
				".git",
				"__pycache__",
				"build",
				"dist",
				"*.lock",
				"*.pyc",
			},
			win = {
				input = {
					keys = {
						-- Mirror old telescope <C-j>/<C-k> navigation + <C-q> to quickfix
						["<C-j>"] = { "list_down", mode = { "i", "n" } },
						["<C-k>"] = { "list_up", mode = { "i", "n" } },
						["<C-q>"] = { "qflist", mode = { "i", "n" } },
					},
				},
			},
			sources = {
				-- Normal mode on open + <c-d> to delete a buffer (mirrors old telescope config)
				buffers = {
					on_show = function() vim.cmd("stopinsert") end,
					win = { input = { keys = { ["<c-d>"] = { "bufdelete", mode = { "i", "n" } } } } },
				},
			},
		},
	},
	config = function(_, opts)
		require("snacks").setup(opts)

		-- UI toggles with which-key integration
		Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
		Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
		Snacks.toggle.diagnostics():map("<leader>ud")
		Snacks.toggle.line_number():map("<leader>ul")
		Snacks.toggle.inlay_hints():map("<leader>uh")
		Snacks.toggle.indent():map("<leader>ug")
		Snacks.toggle.words():map("<leader>uW")
	end,
}
