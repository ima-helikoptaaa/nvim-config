return {
  "rcarriga/nvim-notify",
  config = function()
    local notify = require("notify")
    notify.setup({
      background_colour = "#000000",
      fps = 30,
      render = "default",
      timeout = 3000,
      top_down = true,
    })
    vim.notify = notify
  end
}
