-- ================================================================================================
-- TITLE : nvim-tree.lua
-- ABOUT : A file explorer tree for Neovim, written in Lua.
-- LINKS :
--   > github : https://github.com/nvim-tree/nvim-tree.lua
-- ================================================================================================

return {
	"nvim-tree/nvim-tree.lua",
	lazy = false,
	config = function()
		-- Remove background color from the NvimTree window (ui fix)
		vim.cmd([[hi NvimTreeNormal guibg=NONE ctermbg=NONE]])

		require("nvim-tree").setup({
			filters = {
				dotfiles = false, -- Show hidden files (dotfiles)
<<<<<<< HEAD
				git_ignored = false, -- Show git ignored files
				custom = {}, -- No custom filters
=======
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
			},
			view = {
				adaptive_size = true,
			},
<<<<<<< HEAD
			renderer = {
				hidden_display = "all", -- Show all hidden files
			},
			update_focused_file = {
				enable = true,
			},
=======
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
		})
	end,
}
