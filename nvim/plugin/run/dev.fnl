;; Run the project: `mise run dev`, its output in a split at the bottom.
;; Pressing the key again replaces the running one.

(fn dev-task [root]
  {:name "mise run dev"
   :cmd [:mise :run :dev]
   :cwd root
   :components [{1 :open_output :direction :horizontal :on_start :always}
                :unique
                :default]})

(fn dev []
  (let [root (vim.fs.root 0 :mise.toml)
        overseer (require :overseer)]
    (if root
        (: (overseer.new_task (dev-task root)) :start)
        (vim.notify "dev: no mise.toml here" vim.log.levels.WARN))))

(import-macros {: nmap!} :macros)
(nmap! "<run>r" (dev) "Run project (mise run dev)")
