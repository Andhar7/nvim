-- ================================================================================================
-- TITLE : LSP Tools and Dependencies
-- ABOUT : Essential tools and configurations for LSP functionality
-- ================================================================================================

return {
	-- Mason for LSP/DAP/Linter installer & manager
	{
		"mason-org/mason.nvim",
		opts = {},
		config = function()
			require("utils.diagnostics").setup()
			require("servers")
		end,
	},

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