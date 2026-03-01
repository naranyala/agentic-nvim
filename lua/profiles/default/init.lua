-- =============================================================================
-- Default Profile - Full Featured Configuration with mini.deps
-- =============================================================================
-- Complete mini.nvim-based setup with all modules
-- =============================================================================

-- Load core options and keymaps
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- =============================================================================
-- Setup mini.deps with all plugins
-- =============================================================================
MiniDeps = require("mini.deps")

MiniDeps.setup({
  packages = {
    -- Core mini.nvim library (already loaded, but track it)
    {
      source = "echasnovski/mini.nvim",
      branch = "stable",
    },

    -- Treesitter
    {
      source = "nvim-treesitter/nvim-treesitter",
      depends = {
        "nvim-treesitter/nvim-treesitter-textobjects",
      },
    },

    -- LSP
    {
      source = "neovim/nvim-lspconfig",
      depends = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
      },
    },

    -- Completion
    {
      source = "hrsh7th/nvim-cmp",
      depends = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "rafamadriz/friendly-snippets",
      },
    },

    -- Git
    {
      source = "lewis6991/gitsigns.nvim",
    },

    -- Which-key
    {
      source = "folke/which-key.nvim",
    },

    -- Colorscheme
    {
      source = "folke/tokyonight.nvim",
    },

    -- Custom profile picker (local plugin)
    {
      source = "local/profile-picker",
    },
  },
})

-- Load plugin configurations
require("plugins.mini-core")
require("plugins.mini-workflow")
require("plugins.mini-appearance")
require("plugins.oil")

-- Load local plugins
require("plugins.local.profile-picker").setup()

-- Set colorscheme
vim.cmd.colorscheme("minicyan")
