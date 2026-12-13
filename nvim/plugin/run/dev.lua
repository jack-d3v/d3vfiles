-- [nfnl] plugin/run/dev.fnl
local function dev_task(root)
  return {name = "mise run dev", cmd = {"mise", "run", "dev"}, cwd = root, components = {{"open_output", direction = "horizontal", on_start = "always"}, "unique", "default"}}
end
local function dev()
  local root = vim.fs.root(0, "mise.toml")
  local overseer = require("overseer")
  if root then
    return overseer.new_task(dev_task(root)):start()
  else
    return vim.notify("dev: no mise.toml here", vim.log.levels.WARN)
  end
end
local function _2_()
  return dev()
end
return vim.keymap.set("n", "<leader>rr", _2_, {desc = "Run project (mise run dev)"})
