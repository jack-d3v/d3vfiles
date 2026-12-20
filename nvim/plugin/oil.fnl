(vim.pack.add ["https://github.com/stevearc/oil.nvim"])

(local oil (require :oil))
(local config (require :oil.config))

(oil.setup {:view_options {:show_hidden true}})

(fn reset-win-options []
  (each [option (pairs config.win_options)]
    (vim.cmd (.. "setlocal " option "<"))))

(fn oil-buffer? [buf]
  (vim.startswith (vim.api.nvim_buf_get_name buf) "oil://"))

(local group (vim.api.nvim_create_augroup :oil-fixes {}))

(vim.api.nvim_create_autocmd :BufWinEnter
                             {: group
                              :callback #(when (not= vim.bo.filetype :oil)
                                           (reset-win-options))})

(vim.api.nvim_create_autocmd :FileType
                             {: group
                              :pattern :oil
                              :callback (fn [{: buf}]
                                          (when (not (oil-buffer? buf))
                                            (vim.schedule #(vim.api.nvim_buf_call buf
                                                                                  #(do
                                                                                     (vim.cmd "filetype detect")
                                                                                     (reset-win-options))))))})

(import-macros {: nmap!} :macros)
(nmap! "<leader>o" "<CMD>Oil<CR>" "Open parent directory")
