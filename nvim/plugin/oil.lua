-- [nfnl] plugin/oil.fnl
vim.pack.add({"https://github.com/stevearc/oil.nvim"})
local oil = require("oil")
oil.setup()
return vim.keymap.set("n", "<leader>o", "<CMD>Oil<CR>", {desc = "Open parent directory"})
