;; Build: `mise run build` in the background. Notifies when done; errors
;; go to the quickfix list, which opens if the build fails.

(fn build-task [root]
  {:name "mise run build"
   :cmd [:mise :run :build]
   :cwd root
   :components [{1 :on_output_quickfix :open_on_exit :failure}
                :unique
                :default]})

(fn build []
  (let [root (vim.fs.root 0 :mise.toml)
        overseer (require :overseer)]
    (if root
        (: (overseer.new_task (build-task root)) :start)
        (vim.notify "build: no mise.toml here" vim.log.levels.WARN))))

(import-macros {: nmap!} :macros)
(nmap! "<run>b" (build) "Build project (mise run build)")
