-- =============================================================================
-- Minimal Profile - Core mini.nvim Only
-- =============================================================================
-- Just the essential mini.nvim modules for basic editing
-- =============================================================================

-- Load core options and keymaps
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- =============================================================================
-- Setup mini.deps with minimal plugins
-- =============================================================================
MiniDeps = require("mini.deps")

MiniDeps.setup({
  packages = {
    -- Core mini.nvim library (already loaded)
    {
      source = "echasnovski/mini.nvim",
      branch = "stable",
    },

    -- Which-key for keybinding hints
    {
      source = "folke/which-key.nvim",
    },
  },
})

-- =============================================================================
-- Configure which-key
-- =============================================================================
require("which-key").setup({
  win = {
    border = "rounded",
    padding = { 2, 2, 2, 2 },
  },
  show_help = true,
  show_keys = true,
})

-- Register keymaps with which-key
local wk = require("which-key")
wk.add({
  { "<leader>b", group = "Buffer" },
  { "<leader>c", group = "Code" },
  { "<leader>f", group = "File/Search" },
  { "<leader>p", group = "Profile" },
  { "<leader>s", group = "Session" },
  { "<leader>u", group = "UI Toggle" },
  { "<leader>w", group = "Window/Write" },
  { "gs", group = "Surround" },
  { "g", group = "Go/Global" },
})

-- =============================================================================
-- Configure essential mini.nvim modules
-- =============================================================================

-- Icons
require("mini.icons").setup()

-- Indent guides
require("mini.indentscope").setup({
  draw = {
    delay = 0,
    animation = require("mini.indentscope").gen_animation.none(),
  },
  symbol = "│",
})

-- Text objects
require("mini.ai").setup({
  n_lines = 500,
  silent = true,
})

-- Comments
require("mini.comment").setup()

-- Auto pairs
require("mini.pairs").setup()

-- Surround
require("mini.surround").setup()

-- Bracketed navigation
require("mini.bracketed").setup()

-- Trailing whitespace
require("mini.trailspace").setup()

-- Cursor word highlight
require("mini.cursorword").setup({ delay = 150 })

-- Colorscheme
require("mini.hues").setup()
vim.cmd.colorscheme("minicyan")

-- Statusline
require("mini.statusline").setup()

-- Tabline
require("mini.tabline").setup()
