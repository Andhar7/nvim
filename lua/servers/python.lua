-- ================================================================================================
-- TITLE : Python LSP Setup (Pyright + Pylsp for comprehensive Python support)
-- LINKS :
--   > pyright: https://github.com/microsoft/pyright
--   > pylsp: https://github.com/python-lsp/python-lsp-server
-- ================================================================================================

<<<<<<< HEAD
=======
--- @param capabilities table LSP client capabilities (typically from nvim-cmp or similar)
--- @param on_attach function Callback function executed when LSP attaches to a buffer
--- @return nil This function doesn't return a value, it configures the LSP server
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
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
<<<<<<< HEAD
					typeCheckingMode = "basic",
=======
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
				},
			},
			python = {
				analysis = {
					typeCheckingMode = "basic",
<<<<<<< HEAD
					autoImportCompletions = true,
					stubPath = vim.fn.stdpath("data") .. "/lazy/python-type-stubs",
				},
			},
		},
		root_dir = function(fname)
			return require("lspconfig.util").root_pattern(
				"pyproject.toml",
				"setup.py",
				"setup.cfg",
				"requirements.txt",
				"Pipfile",
				"pyrightconfig.json",
				".git"
			)(fname)
		end,
=======
				},
			},
		},
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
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
<<<<<<< HEAD
					pylsp_mypy = { 
						enabled = true,
						live_mode = false,
						dmypy = false,
					},
					rope_completion = { enabled = true },
					rope_autoimport = { enabled = true },
					jedi_completion = { 
						enabled = true,
						include_params = true,
					},
					jedi_hover = { enabled = true },
					jedi_references = { enabled = true },
					jedi_signature_help = { enabled = true },
					jedi_symbols = { enabled = true },
				},
			},
		},
		root_dir = function(fname)
			return require("lspconfig.util").root_pattern(
				"pyproject.toml",
				"setup.py",
				"setup.cfg",
				"requirements.txt",
				"Pipfile",
				".git"
			)(fname)
		end,
=======
					pylsp_mypy = { enabled = true },
					rope_completion = { enabled = true },
					rope_autoimport = { enabled = true },
				},
			},
		},
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
	})
	vim.lsp.enable("pylsp")
end
