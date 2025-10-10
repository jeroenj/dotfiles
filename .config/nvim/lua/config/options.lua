-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.mouse = ""
vim.opt.clipboard = "unnamedplus"
vim.opt.laststatus = 2 -- have a status line per window
vim.opt.listchars = { tab = "»·", trail = "·", nbsp = "·" }
vim.opt.wrap = true
vim.g.root_spec = { "cwd" }
vim.g.snacks_animate = false

vim.cmd("cnoreabbrev W w")
vim.cmd("cnoreabbrev Q q")
vim.cmd("cnoreabbrev Wq wq")

vim.filetype.add({
	filename = {
		[".checkov.baseline"] = "json",

		["Berksfile"] = "ruby",
		["Brewfile"] = "ruby",
		["Capfile"] = "ruby",
		["Guardfile"] = "ruby",
		["UserGemfile"] = "ruby",

		["Procfile"] = "yaml",
		["Procfile.dev"] = "yaml",
	},
	pattern = {
		[".*.yaml.tftpl"] = "yaml",
	},
})
