-- ================================================================================================
-- TITLE : Python LSP Setup (Pyright + Pylsp for comprehensive Python support)
-- LINKS :
--   > pyright: https://github.com/microsoft/pyright
--   > pylsp: https://github.com/python-lsp/python-lsp-server
-- ================================================================================================

--- @param capabilities table LSP client capabilities (typically from nvim-cmp or similar)
--- @param on_attach function Callback function executed when LSP attaches to a buffer
--- @return nil This function doesn't return a value, it configures the LSP server
return function(capabilities, on_attach)
	-- Pyright for type checking and intellisense
	vim.lsp.config("pyright", {
		capabilities = capabilities,
		on_attach = on_attach,
		settings = {
			pyright = {
				disableOrganizeImports = true, -- Let ruff handle imports
				analysis = {
					useLibraryCodeForTypes = true,
					autoSearchPaths = true,
					diagnosticMode = "workspace",
					autoImportCompletions = true,
				},
			},
			python = {
				analysis = {
					typeCheckingMode = "basic",
				},
			},
		},
	})
	vim.lsp.enable("pyright")

	-- Python LSP for additional features and Django support
	vim.lsp.config("pylsp", {
		capabilities = capabilities,
		on_attach = on_attach,
		settings = {
			pylsp = {
				plugins = {
					-- Disable overlapping features (handled by ruff/pyright)
					pycodestyle = { enabled = false },
					mccabe = { enabled = false },
					pyflakes = { enabled = false },
					flake8 = { enabled = false },
					autopep8 = { enabled = false },
					yapf = { enabled = false },

					-- Enable useful features
					pylsp_mypy = { enabled = true },
					rope_completion = { enabled = true },
					rope_autoimport = { enabled = true },
				},
			},
		},
	})
	vim.lsp.enable("pylsp")
end
