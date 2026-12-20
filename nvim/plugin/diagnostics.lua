-- [nfnl] plugin/diagnostics.fnl
vim.o.signcolumn = "yes"
local severity = vim.diagnostic.severity
local function wrap(text, width)
  local lines = {}
  local line = ""
  for word in text:gmatch("%S+") do
    if ((line ~= "") and ((vim.fn.strdisplaywidth(line) + 1 + vim.fn.strdisplaywidth(word)) > width)) then
      table.insert(lines, line)
      line = word
    else
      if (line == "") then
        line = word
      else
        line = (line .. " " .. word)
      end
    end
  end
  if (line ~= "") then
    table.insert(lines, line)
  else
  end
  return table.concat(lines, "\n")
end
local function format(diagnostic)
  local info = vim.fn.getwininfo(vim.api.nvim_get_current_win())[1]
  local code = (vim.api.nvim_buf_get_lines(diagnostic.bufnr, diagnostic.lnum, (diagnostic.lnum + 1), false)[1] or "")
  local indent = vim.fn.strdisplaywidth(code:sub(1, diagnostic.col))
  local width = (info.width - info.textoff - indent - 7)
  return wrap(diagnostic.message, math.max(20, width))
end
local inline = {current_line = true, format = format}
vim.diagnostic.config({virtual_lines = inline, signs = {text = {[severity.ERROR] = "\226\156\152", [severity.WARN] = "\226\150\178", [severity.INFO] = "\194\187", [severity.HINT] = "\226\154\145"}}, severity_sort = true, float = {source = true}, update_in_insert = false, virtual_text = false})
local function toggle_inline()
  local on = not vim.diagnostic.config().virtual_lines
  vim.diagnostic.config({virtual_lines = (on and inline)})
  local _4_
  if on then
    _4_ = "on"
  else
    _4_ = "off"
  end
  return vim.notify(("inline errors: " .. _4_))
end
local function _6_()
  return toggle_inline()
end
return vim.keymap.set("n", "<leader>te", _6_, {desc = "Toggle inline errors on current line"})
