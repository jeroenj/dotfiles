return {
	"nvim-treesitter/nvim-treesitter",
	opts = function(_, opts)
		vim.list_extend(opts.ensure_installed, {
			"caddy",
			"cmake",
			"comment",
			"css",
			"csv",
			"dockerfile",
			"editorfile",
			"git_config",
			"git_rebase",
			"gitattributes",
			"gitcommit",
			"gitignore",
			"hcl",
			"helm",
			"jq",
			"nginx",
			"ruby",
			"sql",
			"ssh_config",
			"terraform",
			"tmux",
		})
	end,
}
