(set vim.o.signcolumn :yes)

(local severity vim.diagnostic.severity)
(local inline {:current_line true :spacing 2})

(vim.diagnostic.config {:virtual_text inline
                        :signs {:text {severity.ERROR "✘"
                                       severity.WARN "▲"
                                       severity.INFO "»"
                                       severity.HINT "⚑"}}
                        :severity_sort true
                        :update_in_insert false
                        :float {:source true}})

(fn toggle-inline []
  (let [on (not (. (vim.diagnostic.config) :virtual_text))]
    (vim.diagnostic.config {:virtual_text (and on inline)})
    (vim.notify (.. "inline errors: " (if on :on :off)))))

(import-macros {: nmap!} :macros)
(nmap! "<toggle>e" (toggle-inline) "Toggle inline errors on current line")
