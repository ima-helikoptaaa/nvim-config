return {
	"kylechui/nvim-surround",
	version = "*",
	event = { "BufReadPost", "BufNewFile" },
	opts = {
		surrounds = {
			["("] = {
				add = { "( ", " )" },
			},
			["["] = {
				add = { "[ ", " ]" },
			},
			["{"] = {
				add = { "{ ", " }" },
			},
		},
	},
}
