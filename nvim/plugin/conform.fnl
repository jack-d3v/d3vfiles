(vim.pack.add ["https://github.com/stevearc/conform.nvim"])

(local conform (require :conform))
(conform.setup {:format_on_save #(when (. vim.b $1 :format_on_save) {})})

;; gq formats through conform too.
(set vim.o.formatexpr "v:lua.require'conform'.formatexpr()")
