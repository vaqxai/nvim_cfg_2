require "nvchad.options"

-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
local o = vim.o
o.relativenumber = true
o.cursorlineopt = 'both'
o.scrolloff = 5 -- extra lines before/after selected line (extra window vis)
o.sidescrolloff = 8 -- extra columns left/right of selected char
o.shiftwidth=4
o.tabstop=4
o.softtabstop=4
o.expandtab=true
o.cindent = true

vim.g.python_indent = {
  open_paren   = vim.fn.shiftwidth(),
  closed_paren_align_last_line = false,
}

local autocmd = vim.api.nvim_create_autocmd

autocmd("TermOpen", {
    pattern = "*",
    callback = function()
        vim.opt_local.number = true
        vim.opt_local.relativenumber = true
        vim.opt_local.signcolumn = "auto"
    end,
})
