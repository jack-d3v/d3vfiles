(vim.lsp.enable :nixd)

;; formatting
(local conform (require :conform))
(set conform.formatters_by_ft.nix [:nixfmt])
(set vim.b.format_on_save true)

;; syntax highlighting
(import-macros {: wait!} :macros)
(local ts (require :nvim-treesitter))
(wait! (ts.install [:nix]))
(vim.treesitter.start)
