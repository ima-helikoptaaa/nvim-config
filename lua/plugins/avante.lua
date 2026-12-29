return {
	"yetone/avante.nvim",
	-- Never set version = "*" (per upstream warning); build fetches a prebuilt binary.
	build = vim.fn.has("win32") ~= 0
			and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
		or "make",
	event = "VeryLazy",
	cond = not vim.g.work_machine, -- sends code to an LLM provider; check work policy first
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"folke/snacks.nvim",
		"nvim-tree/nvim-web-devicons",
		"MeanderingProgrammer/render-markdown.nvim",
	},
	opts = {
		-- Agentic/chat backend = self-hosted DeepSeek V4 Flash (vLLM/SGLang,
		-- OpenAI-compatible). 284B MoE / 13B active / 1M context — the right
		-- model for multi-file reasoning. Inline FIM completion lives in minuet.lua.
		--
		-- ►► FILL IN THE ENDPOINT + MODEL ID AS SERVED ◄◄
		-- Self-hosted endpoint below is still a placeholder; switch back once it is filled in.
	provider = "claude",
		providers = {
			deepseek_selfhosted = {
				__inherited_from = "openai",
				endpoint = "http://YOUR_BLACKWELL_BOX:8000/v1",
				model = "deepseek-ai/DeepSeek-V4-Flash",
				-- vLLM/SGLang ignore auth; api_key must be non-nil so set a dummy.
				api_key_name = "", -- empty = don't require an env var
				extra_request_body = {
					temperature = 0.6,
					max_tokens = 8192,
				},
			},
			-- Fallback: Claude Pro/Max subscription (run :AvanteAuthClaude once).
			-- Switch by setting provider = "claude" above.
			claude = {
				endpoint = "https://api.anthropic.com",
				model = "claude-opus-5-6",
				auth_type = "max",
				extra_request_body = {
					temperature = 0.75,
					max_tokens = 20480,
				},
			},
		},
		-- Use snacks for input + selector to match the rest of the config
		input = {
			provider = "snacks",
			provider_opts = {
				title = "Avante Input",
				icon = " ",
			},
		},
		selector = {
			provider = "snacks",
		},
		-- Remap off the default <leader>a prefix (collides with Harpoon add)
		-- onto the existing <leader>c "Code" group.
		mappings = {
			ask = "<leader>cc",
			edit = "<leader>ce",
			refresh = "<leader>cr",
			focus = "<leader>cf",
			toggle = {
				default = "<leader>ct",
				debug = "<leader>cd",
				hint = "<leader>ch",
				suggestion = "<leader>cs",
				repomap = "<leader>cR",
			},
			diff = {
				ours = "co",
				theirs = "ct",
				all_theirs = "ca",
				both = "cb",
				cursor = "cc",
				next = "]x",
				prev = "[x",
			},
			files = {
				add_current = "<leader>cb",
			},
		},
	},
}
