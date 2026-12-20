-- [nfnl] ftplugin/c.fnl
vim.lsp.enable("clangd")
local conform = require("conform")
conform.formatters_by_ft.c = {"clang-format"}
vim.b.format_on_save = true
local ts = require("nvim-treesitter")
ts.install({"c"}):wait(300000)
return vim.treesitter.start()
