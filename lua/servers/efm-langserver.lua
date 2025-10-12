-- ================================================================================================
-- TITLE : efm-langserver
-- ABOUT : a general purpose language server protocol implemented here for linters/formatters
-- LINKS :
--   > github : https://github.com/mattn/efm-langserver
--   > configs: https://github.com/creativenull/efmls-configs-nvim/tree/main
-- ================================================================================================

--- @param capabilities table LSP client capabilities (from nvim-cmp)
--- @param on_attach function Callback function executed when LSP attaches to a buffer
--- @return nil
return function(capabilities, on_attach)
	local luacheck = require("efmls-configs.linters.luacheck") -- lua linter
	local stylua = require("efmls-configs.formatters.stylua") -- lua formatter
	local ruff = require("efmls-configs.linters.ruff") -- python linter (replaces flake8)
	local ruff_format = require("efmls-configs.formatters.ruff") -- python formatter (replaces black)
<<<<<<< HEAD
	local black = require("efmls-configs.formatters.black") -- python formatter (backup)
	local mypy = require("efmls-configs.linters.mypy") -- python type checker
=======
	local go_revive = require("efmls-configs.linters.go_revive") -- go linter
	local gofumpt = require("efmls-configs.formatters.gofumpt") -- go formatter
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
	local prettier = require("efmls-configs.formatters.prettier") -- ts/js/solidity/json/docker/html/css/react/svelte/vue formatter
	local eslint_d = require("efmls-configs.linters.eslint_d") -- ts/js/solidity/json/react/svelte/vue linter
	local fixjson = require("efmls-configs.formatters.fixjson") -- json formatter
	local shellcheck = require("efmls-configs.linters.shellcheck") -- bash linter
	local shfmt = require("efmls-configs.formatters.shfmt") -- bash formatter
	local hadolint = require("efmls-configs.linters.hadolint") -- docker linter
<<<<<<< HEAD
	local solhint = require("efmls-configs.linters.solhint") -- solidity linter

	-- Optional Go tools (only if available)
	local go_tools = {}
	local go_status, gofumpt = pcall(require, "efmls-configs.formatters.gofumpt")
	if go_status then
		table.insert(go_tools, gofumpt)
	end
	
	local revive_status, go_revive = pcall(require, "efmls-configs.linters.go_revive")
	if revive_status then
		table.insert(go_tools, go_revive)
	end

	-- Use new vim.lsp.config API for Nvim 0.11+
=======
	-- local cpplint = require("efmls-configs.linters.cpplint") -- c/cpp linter
	-- local clang-format = require("efmls-configs.formatters.clang-format") -- c/cpp formatter
	local solhint = require("efmls-configs.linters.solhint") -- solidity linter

>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
	vim.lsp.config("efm", {
		on_attach = on_attach,
		capabilities = capabilities,
		filetypes = {
			"c",
			"cpp",
			"css",
			"docker",
			"go",
			"html",
			"javascript",
			"javascriptreact",
			"json",
			"jsonc",
			"lua",
			"markdown",
			"python",
			"sh",
			"solidity",
			"svelte",
			"typescript",
			"typescriptreact",
			"vue",
<<<<<<< HEAD
			"yaml",
=======
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
		},
		init_options = {
			documentFormatting = true,
			documentRangeFormatting = true,
			hover = true,
			documentSymbol = true,
			codeAction = true,
			completion = true,
		},
		settings = {
<<<<<<< HEAD
			rootMarkers = { ".git/" },
			languages = {
				css = { prettier },
				docker = { hadolint, prettier },
				go = go_tools, -- Use available Go tools
=======
			languages = {
				-- c = { clang-format, cpplint },
				-- cpp = { clang-format, cpplint },
				css = { prettier },
				docker = { hadolint, prettier },
				go = { gofumpt, go_revive },
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
				html = { prettier },
				javascript = { eslint_d, prettier },
				javascriptreact = { eslint_d, prettier },
				json = { eslint_d, fixjson },
				jsonc = { eslint_d, fixjson },
				lua = { luacheck, stylua },
				markdown = { prettier },
<<<<<<< HEAD
				python = { ruff, ruff_format, mypy },
=======
				python = { ruff, ruff_format },
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
				sh = { shellcheck, shfmt },
				solidity = { solhint, prettier },
				svelte = { eslint_d, prettier },
				typescript = { eslint_d, prettier },
				typescriptreact = { eslint_d, prettier },
				vue = { eslint_d, prettier },
<<<<<<< HEAD
				yaml = { prettier },
=======
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
			},
		},
	})
	vim.lsp.enable("efm")
end
