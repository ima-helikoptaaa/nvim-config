-- Self-hosted inline AI completion (ghost text + blink.cmp source).
-- Points at a FIM-capable code model served on your own box via vLLM/SGLang
-- (OpenAI-compatible /v1/completions endpoint).
--
-- Recommended model: Qwen2.5-Coder-32B (base) — Apache-2.0, best open FIM quality.
-- NOTE: DeepSeek V4 Flash has NO FIM tokens, so it is NOT used here — that model
-- is wired into avante.lua for agentic/chat work instead.
--
-- ►► FILL IN THESE TWO PLACEHOLDERS ◄◄
local FIM_ENDPOINT = "http://YOUR_BLACKWELL_BOX:8000/v1/completions"
local FIM_MODEL = "Qwen/Qwen2.5-Coder-32B" -- must match the model id as served

return {
	"milanglacier/minuet-ai.nvim",
	enabled = false, -- neocursor owns inline predictions; retain self-hosted config for later
	dependencies = { "nvim-lua/plenary.nvim" },
	event = "InsertEnter",
	opts = {
		provider = "openai_fim_compatible",
		n_completions = 1, -- one suggestion; keep latency low for a big model
		context_window = 2048, -- tokens of surrounding code sent as prefix+suffix
		request_timeout = 3, -- seconds; abandon slow requests so typing stays snappy
		throttle = 1000, -- ms between requests while typing
		debounce = 400, -- ms of idle before firing a request
		provider_options = {
			openai_fim_compatible = {
				-- vLLM/SGLang ignore auth, but minuet requires a non-nil api_key.
				-- "TERM" just reads the $TERM env var as a dummy value.
				api_key = "TERM",
				name = "SelfHostedFIM",
				end_point = FIM_ENDPOINT,
				model = FIM_MODEL,
				optional = {
					max_tokens = 128,
					top_p = 0.9,
					stop = { "\n\n" }, -- don't let it run away past a blank line
				},
			},
		},
		-- Ghost-text (Copilot-style) frontend.
		virtualtext = {
			auto_trigger_ft = { "*" }, -- suggest in all filetypes; {} = manual only
			keymap = {
				accept = "<A-y>", -- Alt-y  accept full suggestion
				accept_line = "<A-l>", -- Alt-l  accept one line
				accept_n_lines = "<A-z>", -- Alt-z  accept N lines (prompts for count)
				next = "<A-]>",
				prev = "<A-[>",
				dismiss = "<A-e>",
			},
		},
	},
}
