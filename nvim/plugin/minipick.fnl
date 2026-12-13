(vim.pack.add ["https://github.com/nvim-mini/mini.pick.git"
               "https://github.com/nvim-mini/mini.icons"])

(local icons (require :mini.icons))
(icons.setup)

(local pick (require :mini.pick))
(pick.setup)

(set vim.ui.select pick.ui_select)

(import-macros {: nmap!} :macros)
(nmap! "<find>f" "<CMD>Pick files<CR>" "Find files")
(nmap! "<find>g" "<CMD>Pick grep_live<CR>" "Grep project")
