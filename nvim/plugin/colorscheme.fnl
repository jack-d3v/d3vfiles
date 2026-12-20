(vim.pack.add ["https://github.com/olimorris/onedarkpro.nvim"
               "https://github.com/ellisonleao/gruvbox.nvim.git"])

(local onedarkpro (require :onedarkpro))
(onedarkpro.setup {:highlights {"@keyword.modifier" {:fg "#9da5b4"
                                                     :italic true}
                                "@function.call" {:fg "#61afef" :bold true}
                                "@function.method.call" {:fg "#61afef"
                                                         :bold true}}})

(vim.opt.fillchars:append {:eob " "})

(local gruvbox (require :gruvbox))
(local bg gruvbox.palette.dark0)
(local overrides {:SignColumn {: bg}})
(each [_ colour (ipairs [:Red :Green :Yellow :Blue :Purple :Aqua :Orange])]
  (tset overrides (.. :Gruvbox colour :Sign) {: bg}))

(gruvbox.setup {: overrides})

(set vim.o.background :dark)
(vim.cmd.colorscheme :gruvbox)
