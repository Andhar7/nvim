-- ================================================================================================
-- TITLE : LSP Tools and Dependencies
-- ABOUT : Essential tools and configurations for LSP functionality
-- ================================================================================================

return {
	-- Mason for LSP/DAP/Linter installer & manager
	{
<<<<<<< HEAD
		"williamboman/mason.nvim",
		lazy = false,
		priority = 100,
		opts = {
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗"
				}
			}
		},
		config = function(_, opts)
			require("mason").setup(opts)
			require("utils.diagnostics").setup()
			require("utils.mason").setup_commands()
			
			-- Schedule server setup after mason is ready
			vim.schedule(function()
				require("servers")
			end)
		end,
	},

	-- Bridge between mason.nvim and built-in LSP
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" },
		lazy = false,
		priority = 98,
		opts = {
			ensure_installed = {
				"lua_ls",
				"pyright",
				"pylsp", 
				-- "gopls", -- Removed due to installation issues
				"ts_ls", -- Changed back from tsserver
				"bashls",
				"jsonls",
				"yamlls",
				"dockerls",
				"clangd",
				"emmet_ls",
				"tailwindcss",
				"solidity_ls",
				"efm",
			},
			automatic_installation = true,
		},
	},

	-- Auto-install tools (linters, formatters, debuggers)
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		lazy = false,
		priority = 98,
		opts = {
			ensure_installed = {
				-- Lua
				"stylua",
				"luacheck",
				
				-- Python
				"ruff",
				"isort",
				"black",
				"pylint",
				"mypy",
				
				-- JavaScript/TypeScript
				"prettier",
				"eslint_d",
				
				-- Go (removed problematic tools)
				-- "gofumpt", -- Commented out due to installation issues
				-- "golangci-lint", -- Will be installed manually if needed
				
				-- JSON
				"fixjson",
				
				-- Shell
				"shellcheck",
				"shfmt",
				
				-- Docker
				"hadolint",
				
				-- Solidity
				"solhint",
			},
			auto_update = false,
			run_on_start = true,
		},
	},

=======
		"mason-org/mason.nvim",
		opts = {},
		config = function()
			require("utils.diagnostics").setup()
			require("servers")
		end,
	},

>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
	-- Preconfigured EFM Language Server setups for linters/formatters
	{
		"creativenull/efmls-configs-nvim",
		lazy = true,
	},

	-- nvim-cmp source for LSP-based completion
	{
		"hrsh7th/cmp-nvim-lsp",
		lazy = true,
	},
}