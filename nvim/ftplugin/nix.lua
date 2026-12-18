-- [nfnl] ftplugin/nix.fnl
vim.lsp.enable("nixd")
local conform = require("conform")
conform.formatters_by_ft.nix = {"nixfmt"}
vim.b.format_on_save = true
local ts = require("nvim-treesitter")
ts.install({"nix"}):wait(300000)
return vim.treesitter.start()
