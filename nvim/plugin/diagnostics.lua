-- [nfnl] plugin/diagnostics.fnl
vim.o.signcolumn = "yes"
local severity = vim.diagnostic.severity
local inline = {current_line = true, spacing = 2}
vim.diagnostic.config({virtual_text = inline, signs = {text = {[severity.ERROR] = "\226\156\152", [severity.WARN] = "\226\150\178", [severity.INFO] = "\194\187", [severity.HINT] = "\226\154\145"}}, severity_sort = true, float = {source = true}, update_in_insert = false})
local function toggle_inline()
  local on = not vim.diagnostic.config().virtual_text
  vim.diagnostic.config({virtual_text = (on and inline)})
  local _1_
  if on then
    _1_ = "on"
  else
    _1_ = "off"
  end
  return vim.notify(("inline errors: " .. _1_))
end
local function _3_()
  return toggle_inline()
end
return vim.keymap.set("n", "<leader>te", _3_, {desc = "Toggle inline errors on current line"})
