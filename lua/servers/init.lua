local on_attach = require("utils.lsp").on_attach
local capabilities = require("cmp_nvim_lsp").default_capabilities()

<<<<<<< HEAD
print("Loading LSP servers...")

-- Language Server Protocol (LSP)
require("servers.lua_ls")(capabilities, on_attach)
require("servers.python")(capabilities, on_attach)
-- require("servers.gopls")(capabilities, on_attach) -- Commented out due to Mason installation issues
=======
-- Language Server Protocol (LSP)
require("servers.lua_ls")(capabilities, on_attach)
require("servers.python")(capabilities, on_attach)
require("servers.gopls")(capabilities, on_attach)
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
require("servers.jsonls")(capabilities, on_attach)
require("servers.ts_ls")(capabilities, on_attach)
require("servers.bashls")(capabilities, on_attach)
require("servers.clangd")(capabilities, on_attach)
require("servers.dockerls")(capabilities, on_attach)
require("servers.emmet_ls")(capabilities, on_attach)
require("servers.yamlls")(capabilities, on_attach)
require("servers.tailwindcss")(capabilities, on_attach)
require("servers.solidity_ls_nomicfoundation")(capabilities, on_attach)

-- Linters & Formatters
require("servers.efm-langserver")(capabilities, on_attach)
<<<<<<< HEAD

print("LSP servers loaded")
=======
>>>>>>> 7ae8429ce450d6b92411f45ec2109a65abf3ca05
