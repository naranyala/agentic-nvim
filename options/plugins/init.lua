-- =============================================================================
-- Plugins - Unified Entry Point
-- =============================================================================
--
-- Unified interface for both zig and lua plugins.
-- Zig is first citizen - use zig plugins by default.
--
-- Usage in init.lua:
--   -- Use zig plugins (first citizen, default)
--   require("options.plugins.profiles").ide()
--   require("options.plugins.profiles").ide({ zig = true })
--
--   -- Force lua plugins
--   require("options.plugins.profiles").ide({ zig = false })
--
--   -- Direct access
--   local zig = require("options.plugins").zig
--   local lua = require("options.plugins").lua
--   local select = require("options.plugins").select  -- auto-select based on availability

local M = {}

M.zig = require("options.zig-plugins")
M.lua = require("options.lua-plugins")
M.profiles = require("options.plugins.profiles")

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
