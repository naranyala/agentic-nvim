-- =============================================================================
-- Plugins - Profiles
-- =============================================================================
--
-- Supports both zig and lua plugins. Zig is first citizen (default).
-- Use options.plugins.use_zig() or options.plugins.use_lua() to switch.

local M = {}

local function get_plugins(use_zig)
  if use_zig then
    return require("options.zig-plugins")
  end
  return require("options.lua-plugins")
end

M.ide = function(opts)
  opts = opts or {}
  local use_zig = opts.zig ~= false

  local this_file = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p")
  local project_root = vim.fn.fnamemodify(this_file .. "/../..", ":p")
  vim.opt.rtp:prepend(project_root)

  require("options.lua-plugins.bootstrap").bootstrap()
  require("options.lua-plugins.config").setup({ split = true, clipboard = true, updatetime = 250 })

  local p = get_plugins(use_zig)

  if use_zig then
    require("lazy").setup({
      p.colorscheme,
      p.which_key,
      p.notify,
      p.telescope({ recent = true, symbols = true, help = true, fzf = true, ignore_patterns = { "dist", "build" } }),
      p.lsp({ servers = { "lua_ls", "pyright", "tsserver" }, lspkind = true }),
      p.treesitter({ languages = { "lua", "zig", "vim", "vimdoc", "javascript", "typescript", "python", "json", "yaml", "markdown" } }),
      p.git(),
      p.lualine(),
      p.bufferline,
      p.autopairs,
      p.comment,
      p.surround,
      p.bookmark(),
    }, {
      defaults = { lazy = true },
      install = { colorscheme = { "tokyonight" } },
      checker = { enabled = true, notify = false },
      change_detection = { notify = false },
      performance = { rtp = { disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" } } },
    })
  else
    require("lazy").setup({
      p.tokyonight,
      p.which_key,
      p.notify,
      p.editor.oil,
      p.telescope({ recent = true, symbols = true, help = true, fzf = true, ignore_patterns = { "dist", "build" } }),
      p.lsp({ servers = { "lua_ls", "pyright", "tsserver" }, lspkind = true }),
      p.treesitter({ languages = { "lua", "vim", "vimdoc", "javascript", "typescript", "python", "json", "yaml", "markdown" } }),
      p.git.gitsigns(),
      p.ui.lualine(),
      p.ui.bufferline,
      p.editor.autopairs,
      p.editor.comment,
      p.editor.surround,
    }, {
      defaults = { lazy = true },
      install = { colorscheme = { "tokyonight" } },
      checker = { enabled = true, notify = false },
      change_detection = { notify = false },
      performance = { rtp = { disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" } } },
    })
  end
end

M.balanced = function(opts)
  opts = opts or {}
  local use_zig = opts.zig ~= false

  local this_file = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p")
  local project_root = vim.fn.fnamemodify(this_file .. "/../..", ":p")
  vim.opt.rtp:prepend(project_root)

  require("options.lua-plugins.bootstrap").bootstrap()
  require("options.lua-plugins.config").setup({ split = true, clipboard = true })

  local p = get_plugins(use_zig)

  if use_zig then
    require("lazy").setup({
      p.colorscheme,
      p.which_key,
      p.telescope({ recent = true }),
      p.lsp({ servers = { "lua_ls", "pyright" } }),
      p.treesitter({ languages = { "lua", "zig", "vim", "vimdoc", "javascript", "typescript", "python" } }),
      p.git(),
      p.lualine(),
      p.autopairs,
      p.comment,
      p.surround,
    }, {
      defaults = { lazy = true },
      install = { colorscheme = { "tokyonight" } },
      checker = { enabled = false },
      change_detection = { notify = false },
      performance = { rtp = { disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" } } },
    })
  else
    require("lazy").setup({
      p.tokyonight,
      p.ui.which_key,
      p.editor.oil,
      p.telescope({ recent = true }),
      p.lsp({ servers = { "lua_ls", "pyright" } }),
      p.treesitter({ languages = { "lua", "vim", "vimdoc", "javascript", "typescript", "python" } }),
      p.git.gitsigns(),
      p.ui.lualine(),
      p.editor.autopairs,
      p.editor.comment,
      p.editor.surround,
    }, {
      defaults = { lazy = true },
      install = { colorscheme = { "tokyonight" } },
      checker = { enabled = false },
      change_detection = { notify = false },
      performance = { rtp = { disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" } } },
    })
  end
end

M.minimal = function(opts)
  opts = opts or {}
  local use_zig = opts.zig ~= false

  local this_file = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p")
  local project_root = vim.fn.fnamemodify(this_file .. "/../..", ":p")
  vim.opt.rtp:prepend(project_root)

  require("options.lua-plugins.bootstrap").bootstrap()
  require("options.lua-plugins.config").setup({ minimal = true })

  local p = get_plugins(use_zig)

  if use_zig then
    require("lazy").setup({
      p.colorscheme,
      p.telescope(),
      p.lsp({ cmp = false }),
      p.treesitter(),
      p.lualine(),
    }, {
      defaults = { lazy = true },
      install = { colorscheme = { "tokyonight" } },
      checker = { enabled = false },
      change_detection = { notify = false },
    })
  else
    require("lazy").setup({
      p.tokyonight,
      p.editor.oil,
      p.telescope(),
      p.lsp({ cmp = false }),
      p.treesitter(),
      p.ui.lualine(),
    }, {
      defaults = { lazy = true },
      install = { colorscheme = { "tokyonight" } },
      checker = { enabled = false },
      change_detection = { notify = false },
    })
  end
end

M.tpope_classic = function(opts)
  opts = opts or {}
  local use_zig = opts.zig ~= false

  local this_file = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p")
  local project_root = vim.fn.fnamemodify(this_file .. "/../..", ":p")
  vim.opt.rtp:prepend(project_root)

  require("options.lua-plugins.bootstrap").bootstrap()
  require("options.lua-plugins.config").setup({ split = true })

  local p = get_plugins(use_zig)

  if use_zig then
    require("lazy").setup({
      p.colorscheme,
      unpack(p.tpope),
      p.telescope(),
      p.lsp({ cmp = false }),
      p.treesitter(),
      p.lualine(),
    }, {
      defaults = { lazy = true },
      install = { colorscheme = { "tokyonight" } },
      checker = { enabled = false },
      change_detection = { notify = false },
    })
  else
    require("lazy").setup({
      p.tokyonight,
      unpack(p.tpope),
      p.editor.oil,
      p.telescope(),
      p.lsp({ cmp = false }),
      p.treesitter(),
      p.ui.lualine(),
    }, {
      defaults = { lazy = true },
      install = { colorscheme = { "tokyonight" } },
      checker = { enabled = false },
      change_detection = { notify = false },
    })
  end
end

M.performance = function(opts)
  opts = opts or {}
  local use_zig = opts.zig ~= false

  local this_file = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p")
  local project_root = vim.fn.fnamemodify(this_file .. "/../..", ":p")
  vim.opt.rtp:prepend(project_root)

  require("options.lua-plugins.bootstrap").bootstrap()
  require("options.lua-plugins.config").setup({ minimal = true, updatetime = 500 })

  local p = get_plugins(use_zig)

  if use_zig then
    require("lazy").setup({
      p.colorscheme,
      p.telescope(),
      p.lsp({ cmp = false }),
      p.treesitter(),
      p.lualine({ theme = "nightfox", icons = false }),
      p.git(),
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
  else
    require("lazy").setup({
      p.nightfox,
      p.editor.oil,
      p.telescope(),
      p.lsp({ cmp = false }),
      p.treesitter(),
      p.ui.lualine({ theme = "nightfox", icons = false }),
      p.git.gitsigns(),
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
end

return M
