(set vim.o.signcolumn :yes)

(local severity vim.diagnostic.severity)

(fn wrap [text width]
  (let [lines []]
    (var line "")
    (each [word (text:gmatch "%S+")]
      (if (and (not= line "")
               (> (+ (vim.fn.strdisplaywidth line) 1
                     (vim.fn.strdisplaywidth word))
                  width))
          (do
            (table.insert lines line)
            (set line word))
          (set line (if (= line "") word (.. line " " word)))))
    (when (not= line "")
      (table.insert lines line))
    (table.concat lines "\n")))

(fn format [diagnostic]
  (let [info (. (vim.fn.getwininfo (vim.api.nvim_get_current_win)) 1)
        code (or (. (vim.api.nvim_buf_get_lines diagnostic.bufnr
                                                diagnostic.lnum
                                                (+ diagnostic.lnum 1) false)
                    1)
                 "")
        indent (vim.fn.strdisplaywidth (code:sub 1 diagnostic.col))
        width (- info.width info.textoff indent 7)]
    (wrap diagnostic.message (math.max 20 width))))

(local inline {:current_line true : format})

(vim.diagnostic.config {:virtual_text false
                        :virtual_lines inline
                        :signs {:text {severity.ERROR "✘"
                                       severity.WARN "▲"
                                       severity.INFO "»"
                                       severity.HINT "⚑"}}
                        :severity_sort true
                        :update_in_insert false
                        :float {:source true}})

(fn toggle-inline []
  (let [on (not (. (vim.diagnostic.config) :virtual_lines))]
    (vim.diagnostic.config {:virtual_lines (and on inline)})
    (vim.notify (.. "inline errors: " (if on :on :off)))))

(import-macros {: nmap!} :macros)
(nmap! "<toggle>e" (toggle-inline) "Toggle inline errors on current line")
