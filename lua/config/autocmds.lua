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
<<<<<<< HEAD
		
		-- Use synchronous formatting to ensure completion before save
		local params = vim.lsp.util.make_formatting_params()
		local result = vim.lsp.buf_request_sync(0, "textDocument/formatting", params, 2000)
		
		if result and result[1] and result[1].result then
			vim.lsp.util.apply_text_edits(result[1].result, 0, "utf-8")
		end
=======
		vim.lsp.buf.format({ name = "efm", async = true })
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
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

<<<<<<< HEAD
-- Debug command to check which formatters are active
vim.api.nvim_create_user_command("FormatDebug", function()
	local buf = vim.api.nvim_get_current_buf()
	local buf_ft = vim.bo.filetype
	local filename = vim.fn.expand("%:t")
	
	print("=== Format Debug Info ===")
	print("Current file: " .. filename)
	print("Current filetype: " .. buf_ft)
	
	-- Check LSP clients
	local clients = vim.lsp.get_clients({ bufnr = buf })
	print("LSP clients attached: " .. #clients)
	
	for _, client in ipairs(clients) do
		local can_format = client.server_capabilities.documentFormattingProvider
		print("  - " .. client.name .. " (formatting: " .. (can_format and "yes" or "no") .. ")")
	end
	
	-- Check EFM specifically
	local efm = vim.lsp.get_clients({ name = "efm" })
	print("EFM clients found: " .. #efm)
	
	-- Check for external formatters
	print("External formatters available:")
	local formatters = {
		javascript = "npx prettier",
		javascriptreact = "npx prettier", 
		typescript = "npx prettier",
		typescriptreact = "npx prettier",
		python = "python -m black",
		lua = "stylua",
		json = "npx prettier",
		css = "npx prettier",
		scss = "npx prettier",
		html = "npx prettier"
	}
	
	local formatter = formatters[buf_ft]
	if formatter then
		local cmd_parts = vim.split(formatter, " ")
		local executable = cmd_parts[1]
		if vim.fn.executable(executable) == 1 then
			print("  - " .. formatter .. " ✓")
		else
			print("  - " .. formatter .. " ✗ (not installed)")
		end
	else
		print("  - No external formatter configured for " .. buf_ft)
	end
	
	-- Check for prettier config
	if buf_ft:match("javascript") or buf_ft:match("typescript") or buf_ft == "json" or buf_ft == "css" or buf_ft == "html" then
		local prettier_configs = {".prettierrc", ".prettierrc.json", ".prettierrc.js", "prettier.config.js", "package.json"}
		local config_found = false
		for _, config in ipairs(prettier_configs) do
			if vim.fn.filereadable(config) == 1 then
				print("Prettier config found: " .. config)
				config_found = true
				break
			end
		end
		if not config_found then
			print("No prettier config found in current directory")
		end
		if not config_found then
			print("No prettier config found in current directory")
		end
	end
end, { desc = "Debug active formatters" })

-- Enhanced format on save - tries multiple methods
local enhanced_fmt_group = vim.api.nvim_create_augroup("EnhancedFormatOnSave", {})
vim.api.nvim_create_autocmd("BufWritePre", {
	group = enhanced_fmt_group,
	pattern = "*",
	callback = function()
		local filetype = vim.bo.filetype
		local filepath = vim.fn.expand("%:p")
		
		-- Skip if no filetype or temp files
		if filetype == "" or filepath:match("^/tmp") then
			return
		end
		
		-- Method 1: Try LSP formatting first (any LSP client with formatting)
		local clients = vim.lsp.get_clients({ bufnr = 0 })
		for _, client in ipairs(clients) do
			if client.server_capabilities.documentFormattingProvider then
				print("Formatting with " .. client.name)
				vim.lsp.buf.format({ 
					bufnr = 0, 
					name = client.name,
					timeout_ms = 2000 
				})
				return
			end
		end
		
		-- Method 2: Try external formatters based on filetype
		local format_cmd = nil
		if filetype:match("javascript") or filetype:match("typescript") or filetype == "json" or filetype == "css" then
			-- Check for prettier config or use default
			local prettier_configs = {".prettierrc", ".prettierrc.json", ".prettierrc.js", "prettier.config.js"}
			local has_config = false
			for _, config in ipairs(prettier_configs) do
				if vim.fn.filereadable(config) == 1 then
					has_config = true
					break
				end
			end
			
			if has_config or vim.fn.executable("npx") == 1 then
				format_cmd = "npx prettier --write " .. vim.fn.shellescape(filepath)
			end
		elseif filetype == "python" then
			if vim.fn.executable("ruff") == 1 then
				format_cmd = "ruff format " .. vim.fn.shellescape(filepath)
			elseif vim.fn.executable("black") == 1 then
				format_cmd = "black " .. vim.fn.shellescape(filepath)
			end
		elseif filetype == "lua" then
			if vim.fn.executable("stylua") == 1 then
				format_cmd = "stylua " .. vim.fn.shellescape(filepath)
			end
		end
		
		-- Execute external formatter if available
		if format_cmd then
			print("Formatting with: " .. format_cmd:gsub(vim.fn.shellescape(filepath), vim.fn.fnamemodify(filepath, ":t")))
			local result = vim.fn.system(format_cmd)
			if vim.v.shell_error == 0 then
				-- Reload buffer to show changes
				vim.schedule(function()
					vim.cmd("checktime")
				end)
			else
				vim.notify("External formatter failed: " .. result, vim.log.levels.WARN)
			end
		end
	end,
})

-- Disable old format-on-save autocommands to prevent conflicts
vim.api.nvim_create_augroup("FormatOnSaveGroup", { clear = true })
vim.api.nvim_create_augroup("PrettierFormat", { clear = true })
=======
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
