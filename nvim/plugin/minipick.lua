-- [nfnl] plugin/minipick.fnl
vim.pack.add({"https://github.com/nvim-mini/mini.pick.git", "https://github.com/nvim-mini/mini.icons"})
local icons = require("mini.icons")
icons.setup()
local pick = require("mini.pick")
pick.setup()
vim.ui.select = pick.ui_select
local function grep_selection()
  local _let_1_ = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), {type = vim.fn.mode()})
  local text = _let_1_[1]
  vim.cmd.normal({args = {"\27"}, bang = true})
  return pick.builtin.grep({pattern = text, method = "plain"})
end
vim.keymap.set("n", "<leader>ff", "<CMD>Pick files<CR>", {desc = "Find files"})
vim.keymap.set("n", "<leader>fg", "<CMD>Pick grep_live<CR>", {desc = "Grep project"})
local function _2_()
  return grep_selection()
end
return vim.keymap.set("x", "<leader>fg", _2_, {desc = "Grep project for the selection"})
