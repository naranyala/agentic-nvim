-- =============================================================================
-- Lua Plugins - Colorscheme
-- =============================================================================

local M = {}

M.tokyonight = {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("tokyonight")
  end,
}

M.nightfox = {
  "EdenEast/nightfox.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("nightfox")
  end,
}

return M
