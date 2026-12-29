return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		on_attach = function(bufnr)
			local gs = package.loaded.gitsigns

			local function map(mode, l, r, opts)
				opts = opts or {}
				opts.buffer = bufnr
				vim.keymap.set(mode, l, r, opts)
			end

			-- Navigation
			map("n", "]c", function()
				if vim.wo.diff then
					return "]c"
				end
				vim.schedule(function()
					gs.nav_hunk("next")
				end)
				return "<Ignore>"
			end, { expr = true, desc = "Next hunk" })

			map("n", "[c", function()
				if vim.wo.diff then
					return "[c"
				end
				vim.schedule(function()
					gs.nav_hunk("prev")
				end)
				return "<Ignore>"
			end, { expr = true, desc = "Previous hunk" })

			-- Actions (hunks live under <leader>gh — they are git operations)
			map("n", "<leader>ghs", gs.stage_hunk, { desc = "Stage hunk" })
			map("n", "<leader>ghr", gs.reset_hunk, { desc = "Reset hunk" })
			map("v", "<leader>ghs", function()
				gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
			end, { desc = "Stage hunk" })
			map("v", "<leader>ghr", function()
				gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
			end, { desc = "Reset hunk" })
			map("n", "<leader>ghS", gs.stage_buffer, { desc = "Stage buffer" })
			map("n", "<leader>ghu", gs.reset_buffer_index, { desc = "Unstage buffer" })
			map("n", "<leader>ghR", gs.reset_buffer, { desc = "Reset buffer" })
			map("n", "<leader>ghp", gs.preview_hunk, { desc = "Preview hunk" })
			map("n", "<leader>ghb", function()
				gs.blame_line({ full = true })
			end, { desc = "Blame line" })
			map("n", "<leader>tb", gs.toggle_current_line_blame, { desc = "Toggle line blame" })
			map("n", "<leader>td", gs.preview_hunk_inline, { desc = "Preview deleted lines inline" })

			-- Text object
			map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", { desc = "Select hunk" })

			-- Exit diff mode if accidentally entered
			map("n", "<leader>ghx", "<cmd>diffoff<cr>", { desc = "Exit diff mode" })
		end,
		-- Prevent automatic diff mode issues
		diff_opts = {
			internal = true,
		},
	},
}
