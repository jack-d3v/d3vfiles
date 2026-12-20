-- [nfnl] ftplugin/go.fnl
vim.lsp.config("gopls", {settings = {gopls = {usePlaceholders = false}}})
vim.lsp.enable("gopls")
if (1 == vim.fn.executable("golangci-lint")) then
  vim.lsp.enable("golangci_lint_ls")
else
end
local conform = require("conform")
local util = require("conform.util")
local golangci_config = {".golangci.yml", ".golangci.yaml", ".golangci.toml", ".golangci.json"}
conform.formatters.golangci_fmt = {command = "golangci-lint", args = {"fmt", "--stdin"}, stdin = true, cwd = util.root_file(golangci_config), require_cwd = true}
conform.formatters_by_ft.go = {"golangci_fmt", "gofmt", stop_after_first = true}
vim.b.format_on_save = true
local ts = require("nvim-treesitter")
ts.install({"go"}):wait(300000)
return vim.treesitter.start()
