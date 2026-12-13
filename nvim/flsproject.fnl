;; fennel-ls settings for this config.
{:lua-version :lua5.1          ; Neovim runs LuaJIT, which is Lua 5.1
 :libraries {:nvim true}       ; ~/.local/share/fennel-ls/docsets/nvim.lua
 ;; where (require :x) finds Fennel modules, e.g. lua/mise-compat.fnl
 :fennel-path "./?.fnl;lua/?.fnl;lua/?/init.fnl"
 ;; where (import-macros ... :x) finds macro files, e.g. fnl/macros.fnlm
 :macro-path "fnl/?.fnlm;fnl/?/init.fnlm"}
