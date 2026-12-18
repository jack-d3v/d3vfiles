;; syntax highlighting
(import-macros {: wait!} :macros)
(local ts (require :nvim-treesitter))
(wait! (ts.install [:gomod]))
(vim.treesitter.start)
