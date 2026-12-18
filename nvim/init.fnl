(vim.pack.add ["https://github.com/Olical/nfnl"
               "https://github.com/neovim/nvim-lspconfig"])

(require :mise-bootstrap)

(set vim.g.mapleader " ")

(set vim.o.exrc true)

(import-macros {: nmap!} :macros)
(nmap! "<leader>w" "<CMD>write<CR>" "Save current buffer")
(nmap! "<leader>q" "<CMD>quit<CR>" "Quit all saved buffers")
(nmap! "<leader>s" "<CMD>source<CR>" "Source current buffer")
(nmap! "<leader>R" "<CMD>restart<CR>" "Restart neovim")
(nmap! "<toggle>n" (set vim.wo.number (not vim.wo.number))
       "Toggle line numbers")
