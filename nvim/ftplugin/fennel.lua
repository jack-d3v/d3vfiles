-- [nfnl] ftplugin/fennel.fnl
vim.lsp.enable("fennel_ls")
local conform = require("conform")
conform.formatters_by_ft.fennel = {"fnlfmt"}
local ts = require("nvim-treesitter")
ts.install({"fennel"}):wait(300000)
return vim.treesitter.start()
