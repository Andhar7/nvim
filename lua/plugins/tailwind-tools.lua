-- ================================================================================================
-- TITLE : tailwind-tools
-- ABOUT : An unofficial Tailwind CSS integration and tooling for Neovim.
-- LINKS :
--   > github : https://github.com/luckasRanarison/tailwind-tools.nvim
<<<<<<< HEAD
-- NOTE: Temporarily disabled due to lspconfig deprecation in Nvim 0.11+
=======
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
-- ================================================================================================

return {
	"luckasRanarison/tailwind-tools.nvim",
	name = "tailwind-tools",
	build = ":UpdateRemotePlugins",
<<<<<<< HEAD
	enabled = false, -- Disable until plugin is updated for Nvim 0.11+
=======
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
	},
	opts = {},
}
