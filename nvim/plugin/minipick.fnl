(vim.pack.add ["https://github.com/nvim-mini/mini.pick.git"
               "https://github.com/nvim-mini/mini.icons"])

(local icons (require :mini.icons))
(icons.setup)

(local pick (require :mini.pick))
(pick.setup)

(set vim.ui.select pick.ui_select)

(fn grep-selection []
  (let [[text] (vim.fn.getregion (vim.fn.getpos :v) (vim.fn.getpos ".")
                                 {:type (vim.fn.mode)})]
    (vim.cmd.normal {:args ["\27"] :bang true})
    (pick.builtin.grep {:pattern text :method :plain})))

(import-macros {: nmap! : map!} :macros)
(nmap! "<find>f" "<CMD>Pick files<CR>" "Find files")
(nmap! "<find>g" "<CMD>Pick grep_live<CR>" "Grep project")
(map! :x "<find>g" (grep-selection) "Grep project for the selection")
