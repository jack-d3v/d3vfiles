-- [nfnl] plugin/blink.fnl
vim.pack.add({{src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*")}, "https://github.com/rafamadriz/friendly-snippets"})
local function toggle_menu(cmp)
  if cmp.is_menu_visible() then
    return cmp.hide()
  else
    return cmp.show()
  end
end
local snippet_keywords = {func = true, ["if"] = true, ["for"] = true, switch = true, var = true, map = true, go = true}
local function drop_snippet_keywords(_, items)
  local keyword = require("blink.cmp.types").CompletionItemKind.Keyword
  local tbl_26_ = {}
  local i_27_ = 0
  for _0, item in ipairs(items) do
    local val_28_
    if not ((item.kind == keyword) and snippet_keywords[item.label]) then
      val_28_ = item
    else
      val_28_ = nil
    end
    if (nil ~= val_28_) then
      i_27_ = (i_27_ + 1)
      tbl_26_[i_27_] = val_28_
    else
    end
  end
  return tbl_26_
end
local function in_comment_or_string_3f()
  local _let_4_ = vim.api.nvim_win_get_cursor(0)
  local row = _let_4_[1]
  local col = _let_4_[2]
  local ok, node = pcall(vim.treesitter.get_node, {pos = {(row - 1), math.max(0, (col - 1))}})
  local node0 = (ok and node)
  local found = false
  while (node0 and not found) do
    local kind = node0:type()
    found = ((nil ~= kind:find("comment")) or (nil ~= kind:find("string")))
    node0 = node0:parent()
  end
  return found
end
local function sources()
  if in_comment_or_string_3f() then
    return {}
  else
    return {"lsp", "path", "snippets"}
  end
end
local blink = require("blink.cmp")
return blink.setup({keymap = {preset = "default", ["<C-space>"] = {toggle_menu}, ["<Tab>"] = {"select_and_accept", "snippet_forward", "fallback"}, ["<S-Tab>"] = {"snippet_backward", "fallback"}}, completion = {menu = {auto_show = false}, ghost_text = {enabled = true}, documentation = {auto_show = false}}, signature = {enabled = false}, fuzzy = {sorts = {"exact", "score", "sort_text"}}, sources = {default = sources, providers = {lsp = {transform_items = drop_snippet_keywords}, snippets = {score_offset = -3, opts = {global_snippets = {}}}}}})
