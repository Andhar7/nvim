-- ================================================================================================
-- TITLE : solidity_ls_nomicfoundation (Solidity Language Server) LSP Setup
-- LINKS :
--   > github: https://github.com/NomicFoundation/hardhat-vscode
-- ================================================================================================

--- @param capabilities table LSP client capabilities (typically from nvim-cmp or similar)
--- @param on_attach function Callback function executed when LSP attaches to a buffer
--- @return nil
return function(capabilities, on_attach)
	vim.lsp.config("solidity", {
		capabilities = capabilities,
		on_attach = on_attach,
		single_file_support = true,
		cmd = { "nomicfoundation-solidity-language-server", "--stdio" },
		filetypes = { "solidity" },
		root_dir = vim.fs.find({ ".git" }, { upward = true })[1],
	})
	vim.lsp.enable("solidity")
end
