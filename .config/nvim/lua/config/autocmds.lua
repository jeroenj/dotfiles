-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Strip trailing whitespace on save
local function strip_trailing_whitespaces()
	-- Check if the buffer has the noStripWhitespace flag set
	if vim.b.noStripWhitespace then
		return
	end

	-- Save cursor position
	local view = vim.fn.winsaveview()

	-- Remove trailing whitespace
	vim.cmd([[keeppatterns %s/\s\+$//e]])

	-- Restore cursor position
	vim.fn.winrestview(view)
end

-- Create autocommand group
local group = vim.api.nvim_create_augroup("TrailingWhitespace", { clear = true })

-- Set noStripWhitespace flag for excluded filetypes
local exclude_filetypes = { "conf.erb" }
for _, filetype in ipairs(exclude_filetypes) do
	vim.api.nvim_create_autocmd("FileType", {
		group = group,
		pattern = filetype,
		callback = function()
			vim.b.noStripWhitespace = true
		end,
	})
end

-- Strip trailing whitespace on save
vim.api.nvim_create_autocmd("BufWritePre", {
	group = group,
	pattern = "*",
	callback = strip_trailing_whitespaces,
})
