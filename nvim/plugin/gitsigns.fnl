(vim.pack.add ["https://github.com/lewis6991/gitsigns.nvim"])

(local gitsigns (require :gitsigns))
(gitsigns.setup {:current_line_blame_opts {:delay 300}})

(import-macros {: nmap!} :macros)
(nmap! "<git>t" (gitsigns.toggle_current_line_blame)
       "Git: toggle blame at the end of each line")
