(vim.lsp.enable :fennel_ls)

;; formatting
(local conform (require :conform))
(conform.setup {:format_on_save {}})

;; syntax highlighting
(import-macros {: wait!} :macros)
(local ts (require :nvim-treesitter))
(wait! (ts.install [:fennel]))
(vim.treesitter.start)
