-- =============================================================================
-- Lua Plugins - Git
-- =============================================================================

local keymaps = require("options.lua-plugins.keymaps")

local M = {}

M.gitsigns = function(opts)
  opts = opts or {}
  return {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup({
        on_attach = function(bufnr)
          keymaps.gitsigns(bufnr)
        end,
      })
    end,
  }
end

return M
