-- ================================================================================================
-- TITLE : auto-commands
-- ABOUT : automatically run code on defined events (e.g. save, yank)
-- ================================================================================================

-- Restore last cursor position when reopening a file
local last_cursor_group = vim.api.nvim_create_augroup("LastCursorGroup", {})
vim.api.nvim_create_autocmd("BufReadPost", {
	group = last_cursor_group,
	callback = function()
		local mark = vim.api.nvim_buf_get_mark(0, '"')
		local lcount = vim.api.nvim_buf_line_count(0)
		if mark[1] > 0 and mark[1] <= lcount then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

-- Highlight the yanked text for 200ms
local highlight_yank_group = vim.api.nvim_create_augroup("HighlightYank", {})
vim.api.nvim_create_autocmd("TextYankPost", {
	group = highlight_yank_group,
	pattern = "*",
	callback = function()
		vim.hl.on_yank({
			higroup = "IncSearch",
			timeout = 200,
		})
	end,
})

-- format on save using efm langserver and configured formatters
local lsp_fmt_group = vim.api.nvim_create_augroup("FormatOnSaveGroup", {})
vim.api.nvim_create_autocmd("BufWritePre", {
	group = lsp_fmt_group,
	callback = function()
		local efm = vim.lsp.get_clients({ name = "efm" })
		if vim.tbl_isempty(efm) then
			return
		end
		vim.lsp.buf.format({ name = "efm", async = true })
	end,
})

-- Python-specific autocmds
local python_group = vim.api.nvim_create_augroup("Python", {})
vim.api.nvim_create_autocmd("FileType", {
	group = python_group,
	pattern = "python",
	callback = function()
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
		vim.opt_local.softtabstop = 4
		vim.opt_local.expandtab = true
		vim.opt_local.textwidth = 88 -- Black's line length
	end,
})

-- Django template autocmds
local django_group = vim.api.nvim_create_augroup("Django", {})
vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
	group = django_group,
	pattern = "*/templates/*.html",
	callback = function()
		vim.bo.filetype = "htmldjango"
	end,
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
	group = django_group,
	pattern = {"*.html", "*.htm"},
	callback = function()
		local path = vim.fn.expand("%:p")
		if string.find(path, "templates") then
			vim.bo.filetype = "htmldjango"
		end
	end,
})

-- Set up proper commenting for Django templates
vim.api.nvim_create_autocmd("FileType", {
	group = django_group,
	pattern = "htmldjango",
	callback = function()
		vim.bo.commentstring = "{# %s #}"
	end,
})

