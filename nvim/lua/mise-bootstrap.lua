-- [nfnl] lua/mise-bootstrap.fnl
local paths = vim.fn.systemlist({"mise", "-C", vim.fn.stdpath("config"), "bin-paths"})
vim.env.PATH = (table.concat(paths, ":") .. ":" .. vim.env.PATH)
return nil
