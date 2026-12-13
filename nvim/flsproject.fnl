;; fennel-ls settings for this config.
{;; Neovim runs LuaJIT, which is Lua 5.1
 :lua-version :lua5.1
 ;; the Neovim API docs: ~/.local/share/fennel-ls/docsets/nvim.lua
 :libraries {:nvim true}
 ;; where (require :x) finds Fennel modules, e.g. lua/mise-bootstrap.fnl
 :fennel-path "./?.fnl;lua/?.fnl;lua/?/init.fnl"
 ;; where (import-macros ... :x) finds macro files, e.g. fnl/macros.fnlm
 :macro-path "fnl/?.fnlm;fnl/?/init.fnlm"}
