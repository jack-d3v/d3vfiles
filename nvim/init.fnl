(vim.pack.add ["https://github.com/Olical/nfnl"
               "https://github.com/neovim/nvim-lspconfig"])

(require :mise-bootstrap)

(set vim.g.mapleader " ")


(import-macros {: nmap!} :macros)
(nmap! "<leader>w" "<CMD>write<CR>" "Save current buffer")
(nmap! "<leader>q" "<CMD>quit<CR>" "Quit all saved buffers")
(nmap! "<leader>s" "<CMD>source<CR>" "Source current buffer")
(nmap! "<leader>r" "<CMD>restart<CR>" "Source current buffer")
