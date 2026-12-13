(vim.pack.add ["https://github.com/stevearc/overseer.nvim"])

;; Task runner engine, used by the tasks in this folder.
(local overseer (require :overseer))
(overseer.setup)

(import-macros {: nmap!} :macros)
(nmap! "<run>l" "<CMD>OverseerToggle<CR>" "Task list")
