(vim.pack.add ["https://github.com/stevearc/oil.nvim"])

(local oil (require :oil))

(oil.setup)

(import-macros {: nmap!} :macros)
(nmap! "<leader>o" "<CMD>Oil<CR>" "Open parent directory")
