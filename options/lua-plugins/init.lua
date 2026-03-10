-- =============================================================================
-- Lua Plugins - Main Entry Point
-- =============================================================================

local M = {}

M.colorscheme = require("options.lua-plugins.colorscheme")
M.ui = require("options.lua-plugins.ui")
M.editor = require("options.lua-plugins.editor")
M.lsp = require("options.lua-plugins.lsp")
M.treesitter = require("options.lua-plugins.treesitter")
M.telescope = require("options.lua-plugins.telescope")
M.git = require("options.lua-plugins.git")
M.tpope = require("options.lua-plugins.tpope")
M.bookmark = require("options.lua-plugins.bookmark")
M.config = require("options.lua-plugins.config")
M.bootstrap = require("options.lua-plugins.bootstrap")
M.profiles = require("options.lua-plugins.profiles")

M.tokyonight = M.colorscheme.tokyonight
M.nightfox = M.colorscheme.nightfox
M.oil = M.editor.oil
M.which_key = M.ui.which_key
M.notify = M.ui.notify
M.bufferline = M.ui.bufferline
M.lualine = M.ui.lualine
M.autopairs = M.editor.autopairs
M.comment = M.editor.comment
M.surround = M.editor.surround

return M
