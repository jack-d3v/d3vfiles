-- [nfnl] ftplugin/fennel.fnl
vim.lsp.enable("fennel_ls")
local conform = require("conform")
conform.setup({format_on_save = {}})
local ts = require("nvim-treesitter")
ts.install({"fennel"}):wait(300000)
return vim.treesitter.start()
