-- ================================================================================================
-- TITLE: NeoVim keymaps
-- ABOUT: sets some quality-of-life keymaps
-- ================================================================================================

-- Center screen when jumping
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result (centered)" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })

-- Buffer navigation
vim.keymap.set("n", "<leader>bn", "<Cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>bp", "<Cmd>bprevious<CR>", { desc = "Previous buffer" })

-- Better window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Splitting & Resizing
vim.keymap.set("n", "<leader>sv", "<Cmd>vsplit<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>sh", "<Cmd>split<CR>", { desc = "Split window horizontally" })
vim.keymap.set("n", "<C-Up>", "<Cmd>resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", "<Cmd>resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", "<Cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", "<Cmd>vertical resize +2<CR>", { desc = "Increase window width" })

-- Better indenting in visual mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Better J behavior
vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines and keep cursor position" })

-- Quick config editing
vim.keymap.set("n", "<leader>rc", "<Cmd>e ~/.config/nvim/init.lua<CR>", { desc = "Edit config" })

-- File Explorer
vim.keymap.set("n", "<leader>m", "<Cmd>NvimTreeFocus<CR>", { desc = "Focus on File Explorer" })
vim.keymap.set("n", "<leader>e", "<Cmd>NvimTreeToggle<CR>", { desc = "Toggle File Explorer" })

-- Python/Django specific keybindings
vim.keymap.set("n", "<leader>pm", "<Cmd>terminal python manage.py<CR>", { desc = "Django manage.py" })
vim.keymap.set("n", "<leader>pr", "<Cmd>terminal python manage.py runserver<CR>", { desc = "Django runserver" })
vim.keymap.set("n", "<leader>ps", "<Cmd>terminal python manage.py shell<CR>", { desc = "Django shell" })
vim.keymap.set("n", "<leader>pM", "<Cmd>terminal python manage.py makemigrations<CR>", { desc = "Django makemigrations" })
vim.keymap.set("n", "<leader>pt", "<Cmd>terminal python manage.py test<CR>", { desc = "Django test" })
vim.keymap.set("n", "<leader>pI", "<Cmd>terminal pip install -r requirements.txt<CR>", { desc = "Install requirements" })
vim.keymap.set("n", "<leader>pf", "<Cmd>terminal python -m ruff format .<CR>", { desc = "Format Python code" })
vim.keymap.set("n", "<leader>pl", "<Cmd>terminal python -m ruff check .<CR>", { desc = "Lint Python code" })

<<<<<<< HEAD
-- Manual formatting commands (backup options)
vim.keymap.set("n", "<leader>fm", function()
	local filetype = vim.bo.filetype
	local filename = vim.fn.expand("%:t")
	local filepath = vim.fn.expand("%:p")
	
	-- Check if any LSP client supports formatting
	local clients = vim.lsp.get_clients({ bufnr = 0 })
	local format_clients = {}
	
	for _, client in ipairs(clients) do
		if client.server_capabilities.documentFormattingProvider then
			table.insert(format_clients, client.name)
		end
	end
	
	if #format_clients > 0 then
		-- Use LSP formatting
		print("Formatting with LSP: " .. table.concat(format_clients, ", "))
		vim.lsp.buf.format({ async = false })
		return
	end
	
	-- Fallback to external formatters based on file type
	local format_cmd = nil
	
	if filetype == "javascript" or filetype == "javascriptreact" or filetype == "typescript" or filetype == "typescriptreact" then
		format_cmd = "npx prettier --write " .. vim.fn.shellescape(filepath)
	elseif filetype == "python" then
		format_cmd = "python -m black " .. vim.fn.shellescape(filepath)
	elseif filetype == "lua" then
		format_cmd = "stylua " .. vim.fn.shellescape(filepath)
	elseif filetype == "json" then
		format_cmd = "npx prettier --write " .. vim.fn.shellescape(filepath)
	elseif filetype == "css" or filetype == "scss" then
		format_cmd = "npx prettier --write " .. vim.fn.shellescape(filepath)
	elseif filetype == "html" then
		format_cmd = "npx prettier --write " .. vim.fn.shellescape(filepath)
	else
		vim.notify("No formatter available for filetype: " .. filetype, vim.log.levels.WARN)
		return
	end
	
	if format_cmd then
		print("Formatting with external command: " .. format_cmd)
		local result = vim.fn.system(format_cmd)
		if vim.v.shell_error == 0 then
			vim.cmd("checktime") -- Reload buffer to show changes
			print("Formatting completed")
		else
			vim.notify("Formatting failed: " .. result, vim.log.levels.ERROR)
		end
	end
end, { desc = "Smart format current buffer" })

vim.keymap.set("n", "<leader>fd", "<Cmd>FormatDebug<CR>", { desc = "Debug formatters" })

-- LSP status and management
vim.keymap.set("n", "<leader>ls", function()
	local clients = vim.lsp.get_clients({ bufnr = 0 })
	if #clients == 0 then
		print("No LSP clients attached to current buffer")
	else
		print("LSP clients attached:")
		for _, client in ipairs(clients) do
			local status = client.is_stopped() and "stopped" or "running"
			print("  - " .. client.name .. " (" .. status .. ")")
		end
	end
end, { desc = "LSP status" })

-- Force restart LSP
vim.keymap.set("n", "<leader>lr", "<Cmd>LspRestart<CR>", { desc = "Restart LSP" })

-- Check tool installation
vim.keymap.set("n", "<leader>tc", function()
	print("=== Tool Installation Check ===")
	local tools = {
		"efm-langserver",
		"prettier", 
		"eslint_d",
		"stylua",
		"black",
		"ruff"
	}
	
	for _, tool in ipairs(tools) do
		if vim.fn.executable(tool) == 1 then
			print("✓ " .. tool)
		else
			print("✗ " .. tool .. " (not found)")
		end
	end
	
	-- Check npx tools
	local npx_tools = {"prettier", "eslint"}
	print("\nChecking npx tools:")
	for _, tool in ipairs(npx_tools) do
		local result = vim.fn.system("npx --help > /dev/null 2>&1 && npx " .. tool .. " --version 2>/dev/null")
		if vim.v.shell_error == 0 then
			print("✓ npx " .. tool)
		else
			print("✗ npx " .. tool .. " (not available)")
		end
	end
	
	-- Check LSP server status
	print("\n=== LSP Server Status ===")
	print("Available LSP configs:")
	local available_servers = {
		"efm", "ts_ls", "tailwindcss", "emmet_ls", "jsonls", "yamlls"
	}
	for _, server in ipairs(available_servers) do
		local clients = vim.lsp.get_clients({ name = server })
		print("  " .. server .. ": " .. (#clients > 0 and "running" or "not running"))
	end
end, { desc = "Check tool installation" })

-- Create basic prettier config for current directory
vim.keymap.set("n", "<leader>pc", function()
	local cwd = vim.fn.getcwd()
	local prettier_config = cwd .. "/.prettierrc"
	
	if vim.fn.filereadable(prettier_config) == 0 then
		local config = {
			semi = true,
			singleQuote = true,
			tabWidth = 2,
			trailingComma = "es5",
			printWidth = 80,
			bracketSpacing = true,
			arrowParens = "always"
		}
		
		local config_json = vim.fn.json_encode(config)
		vim.fn.writefile({config_json}, prettier_config)
		print("Created .prettierrc in " .. cwd)
	else
		print(".prettierrc already exists in " .. cwd)
	end
end, { desc = "Create prettier config" })

-- Force start LSP servers for current buffer
vim.keymap.set("n", "<leader>lf", function()
	local filetype = vim.bo.filetype
	print("Attempting to start LSP for filetype: " .. filetype)
	
	if filetype == "javascript" or filetype == "javascriptreact" or filetype == "typescript" or filetype == "typescriptreact" then
		-- Start TypeScript LSP
		vim.lsp.start({
			name = "ts_ls",
			cmd = { "typescript-language-server", "--stdio" },
			filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
			root_dir = vim.fn.getcwd(),
		})
		
		-- Start EFM
		vim.lsp.start({
			name = "efm",
			cmd = { "efm-langserver" },
			filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
			root_dir = vim.fn.getcwd(),
			init_options = { documentFormatting = true },
		})
		
		print("Started TypeScript and EFM LSP servers")
	else
		print("No LSP configuration for filetype: " .. filetype)
	end
end, { desc = "Force start LSP servers" })

-- Debug snippets
vim.keymap.set("n", "<leader>sd", function()
	local luasnip = require("luasnip")
	local filetype = vim.bo.filetype
	
	print("=== Snippet Debug Info ===")
	print("Current filetype: " .. filetype)
	
	-- Check loaded snippets for current filetype
	local available = luasnip.available()
	if available[filetype] then
		print("Available snippets for " .. filetype .. ":")
		for i, snippet in ipairs(available[filetype]) do
			if i <= 10 then -- Show first 10
				print("  - " .. (snippet.trigger or snippet.name or "unnamed"))
			end
		end
		if #available[filetype] > 10 then
			print("  ... and " .. (#available[filetype] - 10) .. " more")
		end
	else
		print("No snippets loaded for filetype: " .. filetype)
	end
	
	-- Check if luasnip is working
	print("LuaSnip status: " .. (luasnip and "loaded" or "not loaded"))
end, { desc = "Debug snippets" })

-- Test snippet expansion
vim.keymap.set("n", "<leader>st", function()
	vim.cmd("normal! irafce")
	vim.cmd("startinsert!")
	print("Type Tab or Enter to expand the rafce snippet")
end, { desc = "Test rafce snippet" })

=======
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
