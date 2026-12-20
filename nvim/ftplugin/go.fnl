(vim.lsp.config :gopls {:settings {:gopls {:usePlaceholders false}}})
(vim.lsp.enable :gopls)

(when (= 1 (vim.fn.executable :golangci-lint))
  (vim.lsp.enable :golangci_lint_ls))

(local conform (require :conform))
(local util (require :conform.util))
(local golangci-config [:.golangci.yml
                        :.golangci.yaml
                        :.golangci.toml
                        :.golangci.json])

(set conform.formatters.golangci_fmt
     {:command :golangci-lint
      :args [:fmt :--stdin]
      :stdin true
      :cwd (util.root_file golangci-config)
      :require_cwd true})

(set conform.formatters_by_ft.go
     {1 :golangci_fmt 2 :gofmt :stop_after_first true})

(set vim.b.format_on_save true)

;; syntax highlighting
(import-macros {: wait!} :macros)
(local ts (require :nvim-treesitter))
(wait! (ts.install [:go]))
(vim.treesitter.start)
