-- Nvim 0.13 deprecated vim.F.if_nil (removed in 0.15) in favour of vim.nonnil, which it
-- already just wraps. bufferline, plenary, LuaSnip, catppuccin, diffview and devicons still
-- call it, flooding :messages with warnings. Alias it so behaviour is identical, minus the
-- warning. Delete this once those plugins have migrated.
if vim.nonnil then
	vim.F.if_nil = vim.nonnil
end

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

require("vim-options")
require("lazy").setup("plugins")

-- Hermes assistant: register nvim server for external notifications
-- Uses one file per PID to avoid read-modify-write races on concurrent exit
vim.api.nvim_create_autocmd("VimEnter", {
	once = true,
	callback = function()
		if vim.g.work_machine then
			return
		end
		vim.schedule(function()
			if vim.v.servername == "" then
				vim.fn.serverstart()
			end
			local reg_dir = vim.fn.stdpath("cache") .. "/nvim_servers"
			vim.fn.mkdir(reg_dir, "p")
			local pid = vim.fn.getpid()
			local entry = vim.fn.json_encode({
				pid = pid,
				addr = vim.v.servername,
				cwd = vim.fn.getcwd(),
				time = os.time(),
			})
			local f = io.open(reg_dir .. "/" .. pid .. ".json", "w")
			if f then
				f:write(entry)
				f:close()
			end
		end)
	end,
})

vim.api.nvim_create_autocmd("VimLeave", {
	once = true,
	callback = function()
		local pid = vim.fn.getpid()
		local file = vim.fn.stdpath("cache") .. "/nvim_servers/" .. pid .. ".json"
		os.remove(file)
	end,
})