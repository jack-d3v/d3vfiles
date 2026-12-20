-- [nfnl] plugin/colorscheme.fnl
vim.pack.add({"https://github.com/olimorris/onedarkpro.nvim", "https://github.com/ellisonleao/gruvbox.nvim.git"})
local onedarkpro = require("onedarkpro")
onedarkpro.setup({highlights = {["@keyword.modifier"] = {fg = "#9da5b4", italic = true}, ["@function.call"] = {fg = "#61afef", bold = true}, ["@function.method.call"] = {fg = "#61afef", bold = true}}})
vim.opt.fillchars:append({eob = " "})
local gruvbox = require("gruvbox")
local bg = gruvbox.palette.dark0
local overrides = {SignColumn = {bg = bg}}
for _, colour in ipairs({"Red", "Green", "Yellow", "Blue", "Purple", "Aqua", "Orange"}) do
  overrides[("Gruvbox" .. colour .. "Sign")] = {bg = bg}
end
gruvbox.setup({overrides = overrides})
vim.o.background = "dark"
return vim.cmd.colorscheme("gruvbox")
