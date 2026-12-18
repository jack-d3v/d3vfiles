-- [nfnl] ftplugin/sql.fnl
local ts = require("nvim-treesitter")
ts.install({"sql"}):wait(300000)
return vim.treesitter.start()
