return {
	"rcarriga/nvim-notify",
	opts = {
		render = "wrapped-compact",
		timeout = 3000,
		max_width = 50,
	},
	config = function(_, opts)
		local notify = require("notify")
		notify.setup(opts)
		vim.notify = notify
	end,
}
