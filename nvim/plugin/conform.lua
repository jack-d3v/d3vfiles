-- [nfnl] plugin/conform.fnl
vim.pack.add({"https://github.com/stevearc/conform.nvim"})
local conform = require("conform")
local function _1_(_241)
  if vim.b[_241].format_on_save then
    return {}
  else
    return nil
  end
end
conform.setup({format_on_save = _1_})
vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
return nil
