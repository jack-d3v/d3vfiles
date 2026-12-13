-- [nfnl] plugin/run/build.fnl
local function build_task(root)
  return {name = "mise run build", cmd = {"mise", "run", "build"}, cwd = root, components = {{"on_output_quickfix", open_on_exit = "failure"}, "unique", "default"}}
end
local function build()
  local root = vim.fs.root(0, "mise.toml")
  local overseer = require("overseer")
  if root then
    return overseer.new_task(build_task(root)):start()
  else
    return vim.notify("build: no mise.toml here", vim.log.levels.WARN)
  end
end
local function _2_()
  return build()
end
return vim.keymap.set("n", "<leader>rb", _2_, {desc = "Build project (mise run build)"})
