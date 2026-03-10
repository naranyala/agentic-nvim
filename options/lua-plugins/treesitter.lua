-- =============================================================================
-- Lua Plugins - Treesitter
-- =============================================================================

local M = {}

M.treesitter = function(opts)
  opts = opts or {}
  return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = opts.languages or { "lua", "vim", "vimdoc" },
        highlight = { enable = true },
        indent = opts.indent ~= false,
      })
    end,
  }
end

return M
