(vim.lsp.enable :fennel_ls)

;; formatting
(local conform (require :conform))
(set conform.formatters_by_ft.fennel [:fnlfmt])
(set vim.b.format_on_save true)

;; syntax highlighting
(import-macros {: wait!} :macros)
(local ts (require :nvim-treesitter))
(wait! (ts.install [:fennel]))
(vim.treesitter.start)
