-- Cursor Tab predictions via the unofficial neocursor bridge.
-- Blink owns Tab and tries neocursor.accept() before its normal fallback chain.
return {
  "teocns/neocursor.nvim",
  commit = "f820c654b7c99c51f1700e956b9eedfb1d73a56b",
  event = "InsertEnter",
  cond = not vim.g.work_machine, -- sends code to Cursor servers
  build = 'uv run --with "httpx[http2]" python -c "import httpx"',
  opts = {
    map_tab = false,
    map_partial = "<M-Right>",
    filetypes = { "python", "lua", "c", "cpp", "cuda", "rust", "go", "javascript", "typescript", "javascriptreact", "typescriptreact", "sh" },
  },
}
