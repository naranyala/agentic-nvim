-- =============================================================================
-- Lua Plugins - TPope Plugins
-- =============================================================================

local M = {}

M.tpope = {
  { "tpope/vim-surround", lazy = false },
  { "tpope/vim-commentary", lazy = false, keys = { { "gc", mode = { "n", "v" } } } },
  { "tpope/vim-fugitive", cmd = { "Git", "Gdiff", "Gblame", "Glog", "Gstatus" } },
  { "tpope/vim-rsi", lazy = false },
  { "tpope/vim-unimpaired", lazy = false },
  { "tpope/vim-repeat", lazy = false },
}

return M
