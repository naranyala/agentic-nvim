-- =============================================================================
-- Neovim Configuration - Main Entry Point
-- =============================================================================
-- Lazy.nvim-based configuration with tpope plugins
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

-- Set leader key BEFORE loading config
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Load base configuration
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Get profile name
local profile = vim.env.NVIM_PROFILE or "system"

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    { import = "profiles." .. profile },
  },
  defaults = {
    lazy = false,  -- Load all plugins immediately!
    version = false,
  },
  install = {
    colorscheme = { "minicyan" },
  },
  checker = {
    enabled = false,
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

-- Load local plugins
require("plugins.local.marks").setup({
  auto_save = true,
  max_marks = 100,
})

-- Keymaps for local plugins
vim.keymap.set("n", "<leader>pp", function()
  require("plugins.local.profile-picker").pick_profile()
end, { desc = "Pick profile" })

vim.keymap.set("n", "<leader>pc", function()
  require("plugins.local.profile-picker").show_current()
end, { desc = "Show current profile" })
