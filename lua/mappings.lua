require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("i", "jk", "<ESC>")
map("n", "<C-l>", ":noh<CR>", { desc = "Disable highlight mode" })
map("n", "<Leader>fs", ":RemoteSSHFSConnect<CR>", { desc = "Connect to Remote SSH" })
map("n", "gR", "<cmd> Telescope lsp_references<CR>", { desc = "Telescope: LSP References" })
map("n", "gS", "<cmd> Telescope diagnostics<CR>", { desc = "Telescope: LSP Diagnostics" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
