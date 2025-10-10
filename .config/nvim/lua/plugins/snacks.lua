return {
	"folke/snacks.nvim",
	opts = {
		picker = {
			enabled = true,
			exclude = {
				".git",
				".terraform",
			},
			formatters = {
				file = {
					truncate = 100,
				},
			},
			sources = {
				explorer = {
					hidden = true,
					ignored = true,
				},
				files = {
					hidden = true,
					ignored = true,
				},
			},
		},
	},
}
