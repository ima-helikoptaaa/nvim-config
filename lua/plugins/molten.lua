return {
  {
    "benlubas/molten-nvim",
    version = "^1.9",
    build = ":UpdateRemotePlugins",
    dependencies = { "3rd/image.nvim" },
    init = function()
      vim.g.molten_auto_open_output = false
      vim.g.molten_virt_text_output = true
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_tick_rate = 142
      vim.g.molten_virt_lines_off_by_1 = true
      vim.g.molten_wrap_output = true
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_auto_image_popup = false
    end,
    lazy = false, -- remote plugin needs early init via :UpdateRemotePlugins
    keys = {
      -- Kernel
      { "<leader>mi", "<cmd>MoltenInit<cr>", desc = "Init kernel" },
      { "<leader>mx", "<cmd>MoltenInterrupt<cr>", desc = "Interrupt kernel" },
      { "<leader>mR", "<cmd>MoltenRestart!<cr>", desc = "Restart kernel" },

      -- Run
      {
        "<leader>mc",
        function()
          local start = vim.fn.search("^```python", "bnW")
          local end_ = vim.fn.search("^```$", "nW")
          if start == 0 or end_ == 0 then
            vim.notify("Not inside a code cell", vim.log.levels.WARN)
            return
          end
          vim.fn.MoltenEvaluateRange(start + 1, end_ - 1)
        end,
        ft = "markdown",
        desc = "Run cell",
      },
      {
        "<leader>ma",
        function()
          local start = vim.fn.search("^```python", "bnW")
          local end_ = vim.fn.search("^```$", "nW")
          if start == 0 or end_ == 0 then
            vim.notify("Not inside a code cell", vim.log.levels.WARN)
            return
          end
          vim.fn.MoltenEvaluateRange(start + 1, end_ - 1)
          vim.fn.search("^```python", "W")
          vim.cmd("nohlsearch")
          vim.cmd("normal! j")
        end,
        ft = "markdown",
        desc = "Run cell and advance",
      },
      {
        "<leader>mA",
        function()
          local save_pos = vim.api.nvim_win_get_cursor(0)
          vim.cmd("normal! gg")
          local last_line = vim.fn.line("$")
          while true do
            local start = vim.fn.search("^```python", "W")
            if start == 0 or start > last_line then
              break
            end
            local end_ = vim.fn.search("^```$", "W")
            if end_ == 0 then
              break
            end
            vim.fn.MoltenEvaluateRange(start + 1, end_ - 1)
          end
          vim.api.nvim_win_set_cursor(0, save_pos)
          vim.notify("All cells queued", vim.log.levels.INFO)
        end,
        ft = "markdown",
        desc = "Run all cells",
      },
      { "<leader>ml", "<cmd>MoltenEvaluateLine<cr>", desc = "Evaluate line" },
      { "<leader>mv", ":<C-u>MoltenEvaluateVisual<CR>gv", mode = "v", desc = "Evaluate selection" },
      { "<leader>mr", "<cmd>MoltenReevaluateCell<cr>", desc = "Re-evaluate cell" },

      -- Output
      { "<leader>mo", "<cmd>MoltenShowOutput<cr>", desc = "Show output" },
      { "<leader>mh", "<cmd>MoltenHideOutput<cr>", desc = "Hide output" },
      { "<leader>md", "<cmd>MoltenDelete<cr>", desc = "Delete cell output" },
      { "<leader>me", "<cmd>MoltenEnterOutput<cr>", desc = "Enter output window" },
      { "<leader>mI", "<cmd>MoltenInspect<cr>", desc = "Inspect variable" },

      -- Navigation
      {
        "]m",
        function()
          local found = vim.fn.search("^```python", "nW")
          if found == 0 then
            vim.notify("No next cell", vim.log.levels.INFO)
            return
          end
          vim.fn.search("^```python", "W")
          vim.cmd("nohlsearch")
          vim.cmd("normal! j")
        end,
        ft = "markdown",
        desc = "Next cell",
      },
      {
        "[m",
        function()
          -- Check if cursor is inside a code cell
          local cur_line = vim.fn.line(".")
          local found = vim.fn.search("^```python", "bnW")
          if found > 0 then
            -- Check if we're inside a cell (look for closing fence after cursor)
            local close = vim.fn.search("^```$", "nW")
            if close > 0 and close > cur_line then
              -- Inside a cell: go to its opening fence
              vim.fn.search("^```python", "bW")
            else
              -- Between cells or after last cell: single backward search
              vim.fn.search("^```python", "bW")
            end
          else
            -- In markdown area: single backward search
            vim.fn.search("^```python", "bW")
          end
          vim.cmd("nohlsearch")
          vim.cmd("normal! j")
        end,
        ft = "markdown",
        desc = "Previous cell",
      },

      -- Cell creation
      {
        "<leader>mp",
        function()
          local end_ = vim.fn.search("^```$", "nW")
          if end_ == 0 then
            end_ = vim.fn.line("$")
          end
          vim.api.nvim_buf_set_lines(0, end_, end_, false, { "", "```python", "", "```" })
          vim.api.nvim_win_set_cursor(0, { end_ + 3, 0 })
          vim.cmd("startinsert")
        end,
        ft = "markdown",
        desc = "New code cell below",
      },
      {
        "<leader>mP",
        function()
          local start = vim.fn.search("^```python", "bnW")
          if start == 0 then
            start = vim.fn.line(".")
          end
          local insert_at = start - 1
          vim.api.nvim_buf_set_lines(0, insert_at, insert_at, false, { "```python", "", "```", "" })
          vim.api.nvim_win_set_cursor(0, { insert_at + 2, 0 })
          vim.cmd("startinsert")
        end,
        ft = "markdown",
        desc = "New code cell above",
      },
      {
        "<leader>mt",
        function()
          local end_ = vim.fn.search("^```$", "nW")
          if end_ == 0 then
            end_ = vim.fn.line("$")
          end
          vim.api.nvim_buf_set_lines(0, end_, end_, false, { "", "" })
          vim.api.nvim_win_set_cursor(0, { end_ + 2, 0 })
          vim.cmd("startinsert")
        end,
        ft = "markdown",
        desc = "New markdown cell below",
      },
      {
        "<leader>mT",
        function()
          local start = vim.fn.search("^```python", "bnW")
          if start == 0 then
            start = vim.fn.line(".")
          end
          local insert_at = start - 1
          vim.api.nvim_buf_set_lines(0, insert_at, insert_at, false, { "", "" })
          vim.api.nvim_win_set_cursor(0, { insert_at + 1, 0 })
          vim.cmd("startinsert")
        end,
        ft = "markdown",
        desc = "New markdown cell above",
      },

      -- Cell management
      {
        "<leader>mD",
        function()
          local start = vim.fn.search("^```python", "bnW")
          if start == 0 then
            vim.notify("Not inside a code cell", vim.log.levels.WARN)
            return
          end
          local end_ = vim.fn.search("^```$", "nW")
          if end_ == 0 then
            return
          end
          local del_start = start
          if start > 1 and vim.fn.getline(start - 1) == "" then
            del_start = start - 1
          end
          vim.api.nvim_buf_set_lines(0, del_start - 1, end_, false, {})
        end,
        ft = "markdown",
        desc = "Delete entire cell",
      },
    },
    config = function()
      -- ── Helpers ────────────────────────────────────────────────
      local function is_notebook(buf)
        buf = buf or vim.api.nvim_get_current_buf()
        return (vim.api.nvim_buf_get_name(buf):match("%.ipynb$") ~= nil)
      end

      -- ── Highlight groups (catppuccin mocha) ────────────────────
      local function setup_highlights()
        local hl = vim.api.nvim_set_hl

        -- Active cell — subtle warm lift
        hl(0, "NbHeaderA", { bg = "#242438" })
        hl(0, "NbBgA", { bg = "#21213a" })
        hl(0, "NbNrA", { fg = "#6c7086", bg = "#21213a" })
        hl(0, "NbSepA", { fg = "#585b70", bg = "#242438" })
        hl(0, "NbLabelA", { fg = "#b4befe", bg = "#242438" })
        hl(0, "NbFootA", { fg = "#45475a" })
        hl(0, "NbBarA", { fg = "#89b4fa", bg = "#242438" })

        -- Inactive cell — barely visible lift
        hl(0, "NbHeader", { bg = "#1e1e30" })
        hl(0, "NbBg", { bg = "#1c1c2e" })
        hl(0, "NbNr", { fg = "#3b3b54", bg = "#1c1c2e" })
        hl(0, "NbSep", { fg = "#313244", bg = "#1e1e30" })
        hl(0, "NbLabel", { fg = "#45475a", bg = "#1e1e30" })
        hl(0, "NbFoot", { fg = "#313244" })
        hl(0, "NbBar", { fg = "#45475a", bg = "#1e1e30" })

        -- Markdown areas
        hl(0, "NbMarkdownNr", { fg = "#313244" })
      end

      setup_highlights()
      vim.api.nvim_create_autocmd("ColorScheme", { callback = setup_highlights })

      -- ── Fold text for frontmatter ──────────────────────────────
      _G._nb_foldtext = function()
        local n = vim.v.foldend - vim.v.foldstart + 1
        return "   notebook metadata (" .. n .. " lines)"
      end

      -- ── Cell parser ────────────────────────────────────────────
      local function parse_cells(buf)
        local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
        local fm_end = 0

        if #lines > 0 and lines[1]:match("^---") then
          for i = 2, math.min(#lines, 50) do
            if lines[i]:match("^---") then
              fm_end = i
              break
            end
          end
        end

        local cells = {}
        local i = fm_end + 1
        while i <= #lines do
          if lines[i]:match("^```python") then
            for j = i + 1, #lines do
              if lines[j]:match("^```$") then
                table.insert(cells, { open = i, close = j })
                i = j
                break
              end
            end
          end
          i = i + 1
        end

        return cells, fm_end
      end

      local function find_active(cells, cursor)
        for idx, c in ipairs(cells) do
          if cursor >= c.open and cursor <= c.close then
            return idx
          end
        end
        return nil
      end

      -- ── Rendering ──────────────────────────────────────────────
      local ns = vim.api.nvim_create_namespace("notebook_ui")
      local group = vim.api.nvim_create_augroup("NotebookUI", { clear = true })
      local render_timer = nil

      local function render(buf, reason)
        if not vim.api.nvim_buf_is_valid(buf) then
          return
        end
        if not is_notebook(buf) then
          return
        end

        local wins = vim.fn.win_findbuf(buf)
        if #wins == 0 then
          return
        end
        local win = wins[1]

        local ok_cursor, cursor_pos = pcall(vim.api.nvim_win_get_cursor, win)
        if not ok_cursor then
          return
        end
        local cursor = cursor_pos[1]

        local cells, fm_end = parse_cells(buf)
        local active_idx = find_active(cells, cursor)

        -- For cursor moves, skip if same cell (per-buffer state to avoid cross-buffer leak)
        if reason == "cursor" and active_idx == vim.b[buf].nb_last_active and #cells == vim.b[buf].nb_last_cell_count then
          return
        end
        vim.b[buf].nb_last_active = active_idx
        vim.b[buf].nb_last_cell_count = #cells

        vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)

        -- Window width for separators (getwininfo accepts winid directly)
        local info = vim.fn.getwininfo(win)
        local textoff = info[1] and info[1].textoff or 0
        local tw = vim.api.nvim_win_get_width(win) - textoff

        -- Fold frontmatter once per buffer
        if fm_end > 0 and not vim.b[buf].nb_fm_folded then
          vim.b[buf].nb_fm_folded = true
          vim.schedule(function()
            pcall(function()
              vim.wo[win].foldmethod = "manual"
              vim.wo[win].foldenable = true
              vim.wo[win].foldtext = "v:lua._nb_foldtext()"
              vim.cmd("silent! 1," .. fm_end .. "fold")
            end)
          end)
        end

        -- Dim line numbers in markdown areas (between cells)
        local covered = {}
        for _, cell in ipairs(cells) do
          for ln = cell.open, cell.close do
            covered[ln] = true
          end
        end
        local total_lines = vim.api.nvim_buf_line_count(buf)
        for ln = fm_end + 1, total_lines do
          if not covered[ln] then
            vim.api.nvim_buf_set_extmark(buf, ns, ln - 1, 0, {
              number_hl_group = "NbMarkdownNr",
            })
          end
        end

        -- Render each cell
        for idx, cell in ipairs(cells) do
          local a = idx == active_idx
          local header_bg = a and "NbHeaderA" or "NbHeader"
          local cell_bg = a and "NbBgA" or "NbBg"
          local cell_nr = a and "NbNrA" or "NbNr"
          local sep_hl = a and "NbSepA" or "NbSep"
          local label_hl = a and "NbLabelA" or "NbLabel"
          local foot_hl = a and "NbFootA" or "NbFoot"
          local bar_hl = a and "NbBarA" or "NbBar"

          local label = string.format(" [%d] ", idx)
          local bar_char = a and "━" or "─"
          local pad = math.max(0, tw - #label)

          -- Opening fence: cell number + horizontal bar
          vim.api.nvim_buf_set_extmark(buf, ns, cell.open - 1, 0, {
            virt_text = {
              { label, label_hl },
              { string.rep(bar_char, pad), bar_hl },
            },
            virt_text_pos = "overlay",
            line_hl_group = header_bg,
            number_hl_group = cell_nr,
          })

          -- Content lines
          for ln = cell.open + 1, cell.close - 1 do
            vim.api.nvim_buf_set_extmark(buf, ns, ln - 1, 0, {
              line_hl_group = cell_bg,
              number_hl_group = cell_nr,
            })
          end

          -- Closing fence: thin rule
          vim.api.nvim_buf_set_extmark(buf, ns, cell.close - 1, 0, {
            virt_text = { { string.rep("─", tw), foot_hl } },
            virt_text_pos = "overlay",
            line_hl_group = cell_bg,
            number_hl_group = cell_nr,
          })
        end
      end

      -- ── Autocmds ───────────────────────────────────────────────
      vim.api.nvim_create_autocmd(
        { "BufEnter", "BufWritePost", "TextChanged", "InsertLeave", "WinResized" },
        {
          group = group,
          callback = function(args)
            if not is_notebook(args.buf) then
              return
            end
            if render_timer then
              render_timer:stop()
            end
            render_timer = vim.defer_fn(function()
              render(args.buf, "full")
              render_timer = nil
            end, 15)
          end,
        }
      )

      vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        group = group,
        callback = function(args)
          if not is_notebook(args.buf) then
            return
          end
          vim.schedule(function()
            render(args.buf, "cursor")
          end)
        end,
      })

      -- Auto-init kernel (once per buffer, per-buffer guard)
      vim.api.nvim_create_autocmd("BufEnter", {
        group = group,
        callback = function(args)
          if not is_notebook(args.buf) then
            return
          end
          if vim.b[args.buf].nb_kernel_init then
            return
          end
          vim.b[args.buf].nb_kernel_init = true
          vim.schedule(function()
            local ok, kernels = pcall(vim.fn.MoltenAvailableKernels)
            if ok and type(kernels) == "table" and #kernels > 0 then
              local ok2, status = pcall(vim.fn.MoltenStatusLineKernels)
              if ok2 and status == "" then
                pcall(vim.cmd, "MoltenInit python3")
              end
            end
          end)
        end,
      })
    end,
  },
  {
    "3rd/image.nvim",
    opts = {
      backend = (vim.env.TERM_PROGRAM == "iTerm.app") and "iterm2" or "kitty",
      integrations = {
        markdown = { enabled = false },
        neorg = { enabled = false },
        html = { enabled = false },
        css = { enabled = false },
      },
      max_width = 100,
      max_height = 40,
      max_height_window_percentage = 50,
      max_width_window_percentage = 70,
      hijack_file_patterns = {},
    },
  },
}
