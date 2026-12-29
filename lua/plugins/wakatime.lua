return {
	"wakatime/vim-wakatime",
	lazy = false,
	cond = not vim.g.work_machine, -- sends file/project names to wakatime.com -- Load on startup to track all activity
}
