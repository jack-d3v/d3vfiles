(vim.pack.add [{:src "https://github.com/saghen/blink.cmp"
                :version (vim.version.range "1.*")}
               "https://github.com/rafamadriz/friendly-snippets"])

(fn toggle-menu [cmp]
  (if (cmp.is_menu_visible) (cmp.hide) (cmp.show)))

(local snippet-keywords {:func true
                         :if true
                         :for true
                         :switch true
                         :var true
                         :map true
                         :go true})

(fn drop-snippet-keywords [_ items]
  (let [keyword (. (require :blink.cmp.types) :CompletionItemKind :Keyword)]
    (icollect [_ item (ipairs items)]
      (when (not (and (= item.kind keyword) (. snippet-keywords item.label)))
        item))))

(fn in-comment-or-string? []
  (let [[row col] (vim.api.nvim_win_get_cursor 0)
        (ok node) (pcall vim.treesitter.get_node
                         {:pos [(- row 1) (math.max 0 (- col 1))]})]
    (var node (and ok node))
    (var found false)
    (while (and node (not found))
      (let [kind (node:type)]
        (set found (or (not= nil (kind:find :comment))
                       (not= nil (kind:find :string))))
        (set node (node:parent))))
    found))

(fn sources []
  (if (in-comment-or-string?) [] [:lsp :path :snippets]))

(local blink (require :blink.cmp))
(blink.setup {:keymap {:preset :default
                       :<C-space> [toggle-menu]
                       :<Tab> [:select_and_accept :snippet_forward :fallback]
                       :<S-Tab> [:snippet_backward :fallback]}
              :completion {:menu {:auto_show false}
                           :ghost_text {:enabled true}
                           :documentation {:auto_show false}}
              :signature {:enabled false}
              :fuzzy {:sorts [:exact :score :sort_text]}
              :sources {:default sources
                        :providers {:lsp {:transform_items drop-snippet-keywords}
                                    :snippets {:score_offset -3
                                               :opts {:global_snippets []}}}}})
