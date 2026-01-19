require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "rust_analyzer", "basedpyright", "css-lsp", "html-lsp", "lua-language-server" }
vim.lsp.enable(servers)
-- read :h vim.lsp.config for changing options of lsp servers 
