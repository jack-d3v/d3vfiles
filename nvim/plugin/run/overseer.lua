-- [nfnl] plugin/run/overseer.fnl
vim.pack.add({"https://github.com/stevearc/overseer.nvim"})
local overseer = require("overseer")
overseer.setup()
return vim.keymap.set("n", "<leader>rl", "<CMD>OverseerToggle<CR>", {desc = "Task list"})
