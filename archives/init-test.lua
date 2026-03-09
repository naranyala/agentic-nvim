-- =============================================================================
-- Neovim Configuration - Main Entry Point (TEST - No local plugins)
-- =============================================================================
-- Lazy.nvim-based configuration
-- =============================================================================

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Load base configuration
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Get profile name
local profile = vim.env.NVIM_PROFILE or "system"

-- Setup lazy.nvim with profile
require("lazy").setup({
  spec = {
    { import = "profiles." .. profile },
  },
  defaults = {
    lazy = false,
    version = false,
  },
  install = {
    colorscheme = { "minicyan" },
  },
  checker = {
    enabled = false,  -- Disable auto-check for testing
    notify = false,
  },
  change_detection = {
    notify = false,
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
