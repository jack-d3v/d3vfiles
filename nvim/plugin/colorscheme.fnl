(vim.pack.add ["https://github.com/olimorris/onedarkpro.nvim"])

(local onedarkpro (require :onedarkpro))
(onedarkpro.setup {:highlights {"@keyword.modifier" {:fg "#9da5b4"
                                                     :italic true}
                                "@function.call" {:fg "#61afef" :bold true}
                                "@function.method.call" {:fg "#61afef"
                                                         :bold true}}})

(vim.cmd.colorscheme :onedark)
