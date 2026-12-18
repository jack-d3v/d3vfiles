-- [nfnl] ftplugin/gomod.fnl
local ts = require("nvim-treesitter")
ts.install({"gomod"}):wait(300000)
return vim.treesitter.start()
