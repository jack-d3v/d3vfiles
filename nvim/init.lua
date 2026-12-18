-- [nfnl] init.fnl
vim.pack.add({"https://github.com/Olical/nfnl", "https://github.com/neovim/nvim-lspconfig"})
require("mise-bootstrap")
vim.g.mapleader = " "
vim.o.exrc = true
vim.keymap.set("n", "<leader>w", "<CMD>write<CR>", {desc = "Save current buffer"})
vim.keymap.set("n", "<leader>q", "<CMD>quit<CR>", {desc = "Quit all saved buffers"})
vim.keymap.set("n", "<leader>s", "<CMD>source<CR>", {desc = "Source current buffer"})
vim.keymap.set("n", "<leader>R", "<CMD>restart<CR>", {desc = "Restart neovim"})
local function _1_()
  vim.wo.number = not vim.wo.number
  return nil
end
return vim.keymap.set("n", "<leader>tn", _1_, {desc = "Toggle line numbers"})
