-- =============================================================================
-- Lua Plugins - Profiles
-- =============================================================================

local M = {}

M.ide = function()
  local this_file = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p")
  local project_root = vim.fn.fnamemodify(this_file .. "/../..", ":p")
  vim.opt.rtp:prepend(project_root)

  require("options.lua-plugins.bootstrap").bootstrap()
  require("options.lua-plugins.config").setup({ split = true, clipboard = true, updatetime = 250 })

  local plugins = require("options.lua-plugins")

  require("lazy").setup({
    plugins.tokyonight,
    plugins.which_key,
    plugins.notify,
    plugins.oil,
    plugins.telescope({ recent = true, symbols = true, help = true, fzf = true, ignore_patterns = { "dist", "build" } }),
    plugins.lsp({ servers = { "lua_ls", "pyright", "tsserver" }, lspkind = true }),
    plugins.treesitter({ languages = { "lua", "vim", "vimdoc", "javascript", "typescript", "python", "json", "yaml", "markdown" } }),
    plugins.git.gitsigns(),
    plugins.ui.lualine(),
    plugins.ui.bufferline,
    plugins.editor.autopairs,
    plugins.editor.comment,
    plugins.editor.surround,
  }, {
    defaults = { lazy = true },
    install = { colorscheme = { "tokyonight" } },
    checker = { enabled = true, notify = false },
    change_detection = { notify = false },
    performance = { rtp = { disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" } } },
  })
end

M.balanced = function()
  local this_file = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p")
  local project_root = vim.fn.fnamemodify(this_file .. "/../..", ":p")
  vim.opt.rtp:prepend(project_root)

  require("options.lua-plugins.bootstrap").bootstrap()
  require("options.lua-plugins.config").setup({ split = true, clipboard = true })

  local plugins = require("options.lua-plugins")

  require("lazy").setup({
    plugins.tokyonight,
    plugins.ui.which_key,
    plugins.editor.oil,
    plugins.telescope({ recent = true }),
    plugins.lsp({ servers = { "lua_ls", "pyright" } }),
    plugins.treesitter({ languages = { "lua", "vim", "vimdoc", "javascript", "typescript", "python" } }),
    plugins.git.gitsigns(),
    plugins.ui.lualine(),
    plugins.editor.autopairs,
    plugins.editor.comment,
    plugins.editor.surround,
  }, {
    defaults = { lazy = true },
    install = { colorscheme = { "tokyonight" } },
    checker = { enabled = false },
    change_detection = { notify = false },
    performance = { rtp = { disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" } } },
  })
end

M.minimal = function()
  local this_file = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p")
  local project_root = vim.fn.fnamemodify(this_file .. "/../..", ":p")
  vim.opt.rtp:prepend(project_root)

  require("options.lua-plugins.bootstrap").bootstrap()
  require("options.lua-plugins.config").setup({ minimal = true })

  local plugins = require("options.lua-plugins")

  require("lazy").setup({
    plugins.tokyonight,
    plugins.editor.oil,
    plugins.telescope(),
    plugins.lsp({ cmp = false }),
    plugins.treesitter(),
    plugins.ui.lualine(),
  }, {
    defaults = { lazy = true },
    install = { colorscheme = { "tokyonight" } },
    checker = { enabled = false },
    change_detection = { notify = false },
  })
end

M.tpope_classic = function()
  local this_file = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p")
  local project_root = vim.fn.fnamemodify(this_file .. "/../..", ":p")
  vim.opt.rtp:prepend(project_root)

  require("options.lua-plugins.bootstrap").bootstrap()
  require("options.lua-plugins.config").setup({ split = true })

  local plugins = require("options.lua-plugins")

  require("lazy").setup({
    plugins.tokyonight,
    unpack(plugins.tpope),
    plugins.editor.oil,
    plugins.telescope(),
    plugins.lsp({ cmp = false }),
    plugins.treesitter(),
    plugins.ui.lualine(),
  }, {
    defaults = { lazy = true },
    install = { colorscheme = { "tokyonight" } },
    checker = { enabled = false },
    change_detection = { notify = false },
  })
end

M.performance = function()
  local this_file = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p")
  local project_root = vim.fn.fnamemodify(this_file .. "/../..", ":p")
  vim.opt.rtp:prepend(project_root)

  require("options.lua-plugins.bootstrap").bootstrap()
  require("options.lua-plugins.config").setup({ minimal = true, updatetime = 500 })

  local plugins = require("options.lua-plugins")

  require("lazy").setup({
    plugins.nightfox,
    plugins.editor.oil,
    plugins.telescope(),
    plugins.lsp({ cmp = false }),
    plugins.treesitter(),
    plugins.ui.lualine({ theme = "nightfox", icons = false }),
    plugins.git.gitsigns(),
  }, {
    defaults = { lazy = true },
    install = { colorscheme = { "nightfox" } },
    checker = { enabled = false },
    change_detection = { enabled = false },
    performance = {
      rtp = { disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin", "netrwPlugin", "rrhelper", "spellfile_plugin", "matchit" } },
      cache = { enabled = true },
    },
  })
end

return M
