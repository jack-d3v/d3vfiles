;; Test watcher: runs the project's `mise run test` in the background and
;; again after every save inside the project. Failures go to the quickfix
;; list; you get a notification when tests start or stop passing.

(var watcher nil)

(fn test-task [root]
  {:name "mise run test (watch)"
   :cmd [:mise :run :test]
   :cwd root
   :components [{1 :restart_on_save :paths [root]}
                {1 :on_output_quickfix :open_on_exit :failure}
                {1 :on_complete_notify :on_change true}
                :on_exit_set_status]})

(fn start-watcher [root]
  (let [overseer (require :overseer)]
    (set watcher (overseer.new_task (test-task root)))
    (watcher:start)))

(fn stop-watcher []
  (watcher:dispose true)
  (set watcher nil)
  (vim.notify "tests: watcher off"))

(fn toggle-watcher []
  (let [root (vim.fs.root 0 :mise.toml)]
    (if watcher
        (stop-watcher)
        (if root
            (start-watcher root)
            (vim.notify "tests: no mise.toml here" vim.log.levels.WARN)))))

(import-macros {: nmap!} :macros)
(nmap! "<run>w" (toggle-watcher) "Toggle test watcher")
