-- ================================================================================================
-- TITLE : dockerls (Docker Language Server) LSP Setup
-- LINKS :
--   > github: https://github.com/rcjsuen/dockerfile-language-server-nodejs
-- ================================================================================================

--- @param capabilities table LSP client capabilities (typically from nvim-cmp or similar)
--- @param on_attach function Callback function executed when LSP attaches to a buffer
--- @return nil
return function(capabilities, on_attach)
	vim.lsp.config("dockerls", {
		capabilities = capabilities,
		on_attach = on_attach,
		filetypes = { "dockerfile" },
	})
	vim.lsp.enable("dockerls")
end
