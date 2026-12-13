-- [nfnl] plugin/minipick.fnl
vim.pack.add({"https://github.com/nvim-mini/mini.pick.git", "https://github.com/nvim-mini/mini.icons"})
local icons = require("mini.icons")
icons.setup()
local pick = require("mini.pick")
pick.setup()
vim.ui.select = pick.ui_select
vim.keymap.set("n", "<leader>ff", "<CMD>Pick files<CR>", {desc = "Find files"})
return vim.keymap.set("n", "<leader>fg", "<CMD>Pick grep_live<CR>", {desc = "Grep project"})
