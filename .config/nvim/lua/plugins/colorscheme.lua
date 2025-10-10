return {
	{ "Mofiqul/dracula.nvim" },
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "dracula",
		},
		init = function()
			require("dracula").setup({
				transparent_bg = true,
				colors = {
					bg = "#000000",
				},
			})
		end,
	},
}
