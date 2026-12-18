(vim.pack.add ["https://github.com/stevearc/oil.nvim"])

(local oil (require :oil))
(local config (require :oil.config))

(oil.setup)

(vim.api.nvim_create_autocmd :BufWinEnter
                             {:group (vim.api.nvim_create_augroup :oil-reset-win-options
                                                                  {})
                              :callback #(when (not= vim.bo.filetype :oil)
                                           (each [option (pairs config.win_options)]
                                             (vim.cmd (.. "setlocal " option
                                                          "<"))))})

(import-macros {: nmap!} :macros)
(nmap! "<leader>o" "<CMD>Oil<CR>" "Open parent directory")
