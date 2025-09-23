-- ================================================================================================
-- TITLE : Django Development Plugins
-- ABOUT : Essential plugins for Django development in Neovim
-- ================================================================================================

return {
	-- Django template syntax highlighting
	{
		"tweekmonster/django-plus.vim",
		ft = { "python", "htmldjango", "django" },
		config = function()
			vim.g.django_plus_default_settings = 1
		end,
	},

	-- Better HTML template support for Django
	{
		"Glench/Vim-Jinja2-Syntax",
		ft = { "html", "htmldjango", "jinja", "jinja2" },
	},

	-- Python virtual environment support
	{
		"linux-cultist/venv-selector.nvim",
		dependencies = {
			"mfussenegger/nvim-dap",
			"mfussenegger/nvim-dap-python",
		},
		lazy = false,
		config = function()
			require("venv-selector").setup({
				settings = {
					search = {
						anaconda_base = { command = "fd python$ ~/.conda/envs --full-path" },
						anaconda_envs = { command = "fd python$ ~/.conda/envs --full-path" },
						pipenv = { command = "fd pyvenv.cfg ~/.local/share/virtualenvs --full-path" },
						pyenv = { command = "fd python$ ~/.pyenv/versions --full-path" },
						venv = { command = "fd python$ ~/.local/share/virtualenvs --full-path" },
						workspace = { command = "fd python$ . --type f --full-path" },
					},
				},
			})
		end,
		keys = {
			{ "<leader>vs", "<cmd>VenvSelect<cr>" },
			{ "<leader>vc", "<cmd>VenvSelectCached<cr>" },
		},
	},

	-- Python testing
	{
		"nvim-neotest/neotest",
		dependencies = {
			"nvim-neotest/nvim-nio",
			"nvim-lua/plenary.nvim",
			"antoinemadec/FixCursorHold.nvim",
			"nvim-treesitter/nvim-treesitter",
			"nvim-neotest/neotest-python",
		},
		config = function()
			require("neotest").setup({
				adapters = {
					require("neotest-python")({
						dap = { justMyCode = false },
						args = { "--log-level", "DEBUG" },
						runner = "pytest",
					}),
				},
			})
		end,
		keys = {
			{ "<leader>tt", function() require("neotest").run.run() end, desc = "Run Test" },
			{ "<leader>tT", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Run All Tests" },
			{ "<leader>td", function() require("neotest").run.run({strategy = "dap"}) end, desc = "Debug Test" },
			{ "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Test Summary" },
			{ "<leader>to", function() require("neotest").output.open({ enter = true }) end, desc = "Test Output" },
		},
	},
}