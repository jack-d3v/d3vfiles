-- [nfnl] plugin/oil.fnl
vim.pack.add({"https://github.com/stevearc/oil.nvim"})
local oil = require("oil")
local config = require("oil.config")
oil.setup()
local function _1_()
  if (vim.bo.filetype ~= "oil") then
    for option in pairs(config.win_options) do
      vim.cmd(("setlocal " .. option .. "<"))
    end
    return nil
  else
    return nil
  end
end
vim.api.nvim_create_autocmd("BufWinEnter", {group = vim.api.nvim_create_augroup("oil-reset-win-options", {}), callback = _1_})
return vim.keymap.set("n", "<leader>o", "<CMD>Oil<CR>", {desc = "Open parent directory"})
