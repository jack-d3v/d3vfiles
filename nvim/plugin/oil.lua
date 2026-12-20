-- [nfnl] plugin/oil.fnl
vim.pack.add({"https://github.com/stevearc/oil.nvim"})
local oil = require("oil")
local config = require("oil.config")
oil.setup({view_options = {show_hidden = true}})
local function reset_win_options()
  for option in pairs(config.win_options) do
    vim.cmd(("setlocal " .. option .. "<"))
  end
  return nil
end
local function oil_buffer_3f(buf)
  return vim.startswith(vim.api.nvim_buf_get_name(buf), "oil://")
end
local group = vim.api.nvim_create_augroup("oil-fixes", {})
local function _1_()
  if (vim.bo.filetype ~= "oil") then
    return reset_win_options()
  else
    return nil
  end
end
vim.api.nvim_create_autocmd("BufWinEnter", {group = group, callback = _1_})
local function _4_(_3_)
  local buf = _3_.buf
  if not oil_buffer_3f(buf) then
    local function _5_()
      local function _6_()
        vim.cmd("filetype detect")
        return reset_win_options()
      end
      return vim.api.nvim_buf_call(buf, _6_)
    end
    return vim.schedule(_5_)
  else
    return nil
  end
end
vim.api.nvim_create_autocmd("FileType", {group = group, pattern = "oil", callback = _4_})
return vim.keymap.set("n", "<leader>o", "<CMD>Oil<CR>", {desc = "Open parent directory"})
