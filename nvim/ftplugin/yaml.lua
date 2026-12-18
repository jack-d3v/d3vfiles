-- [nfnl] ftplugin/yaml.fnl
local ts = require("nvim-treesitter")
ts.install({"yaml"}):wait(300000)
return vim.treesitter.start()
