-- ================================================================================================
-- TITLE : tailwind-tools
-- ABOUT : An unofficial Tailwind CSS integration and tooling for Neovim.
-- LINKS :
--   > github : https://github.com/luckasRanarison/tailwind-tools.nvim
-- NOTE: Temporarily disabled due to lspconfig deprecation in Nvim 0.11+
-- ================================================================================================

return {
	"luckasRanarison/tailwind-tools.nvim",
	name = "tailwind-tools",
	build = ":UpdateRemotePlugins",
	enabled = false, -- Disable until plugin is updated for Nvim 0.11+
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
	},
	opts = {},
}
