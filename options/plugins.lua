-- =============================================================================
-- Plugins - Unified Interface
-- =============================================================================
--
-- Zig plugins are first-class citizens. This module provides a unified
-- interface to use either zig or lua plugins, with zig as the default.
--
-- Usage:
--   local plugins = require("options.plugins")
--
--   -- Use zig plugins (first citizen, default)
--   plugins.zig.telescope()
--   plugins.zig.lsp()
--
--   -- Fallback to lua plugins when zig not available
--   plugins.lua.telescope()
--   plugins.lua.lsp()
--
--   -- Auto-select: prefers zig, falls back to lua
--   plugins.select.telescope()
--   plugins.select.lsp()

local M = {}

M.zig = require("options.zig-plugins")
M.lua = require("options.lua-plugins")

M.select = setmetatable({}, {
  __index = function(_, key)
    if M.zig.has_zig and M.zig.has_zig() then
      return M.zig[key]
    end
    return M.lua[key]
  end,
})

M.use_zig = function()
  return M.zig
end

M.use_lua = function()
  return M.lua
end

M.is_zig_available = function()
  return M.zig.has_zig and M.zig.has_zig() or false
end

return M
