-- [nfnl] plugin/gitsigns.fnl
vim.pack.add({"https://github.com/lewis6991/gitsigns.nvim"})
local gitsigns = require("gitsigns")
gitsigns.setup({current_line_blame_opts = {delay = 300}})
local function _1_()
  return gitsigns.toggle_current_line_blame()
end
return vim.keymap.set("n", "<leader>gt", _1_, {desc = "Git: toggle blame at the end of each line"})
