;; Tools from this config's mise.toml (fennel-ls, fnlfmt) on nvim's PATH,
;; wherever nvim was started from. Runs when required: (require :mise-bootstrap)
(let [paths (vim.fn.systemlist [:mise :-C (vim.fn.stdpath :config) :bin-paths])]
  (set vim.env.PATH (.. (table.concat paths ":") ":" vim.env.PATH)))
