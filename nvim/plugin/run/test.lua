-- [nfnl] plugin/run/test.fnl
local watcher = nil
local function test_task(root)
  return {name = "mise run test (watch)", cmd = {"mise", "run", "test"}, cwd = root, components = {{"restart_on_save", paths = {root}}, {"on_output_quickfix", open_on_exit = "failure"}, {"on_complete_notify", on_change = true}, "on_exit_set_status"}}
end
local function start_watcher(root)
  local overseer = require("overseer")
  watcher = overseer.new_task(test_task(root))
  return watcher:start()
end
local function stop_watcher()
  watcher:dispose(true)
  watcher = nil
  return vim.notify("tests: watcher off")
end
local function toggle_watcher()
  local root = vim.fs.root(0, "mise.toml")
  if watcher then
    return stop_watcher()
  else
    if root then
      return start_watcher(root)
    else
      return vim.notify("tests: no mise.toml here", vim.log.levels.WARN)
    end
  end
end
local function _3_()
  return toggle_watcher()
end
return vim.keymap.set("n", "<leader>rw", _3_, {desc = "Toggle test watcher"})
