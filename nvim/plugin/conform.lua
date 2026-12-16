-- [nfnl] plugin/conform.fnl
vim.pack.add({"https://github.com/stevearc/conform.nvim"})
local conform = require("conform")
conform.setup({format_on_save = {}})
vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
return nil
