(vim.lsp.enable :clangd)

;; formatting
(local conform (require :conform))
(set conform.formatters_by_ft.c [:clang-format])
(set vim.b.format_on_save true)

;; syntax highlighting
(import-macros {: wait!} :macros)
(local ts (require :nvim-treesitter))
(wait! (ts.install [:c]))
(vim.treesitter.start)
