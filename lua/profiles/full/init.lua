-- =============================================================================
-- Full Profile - Complete Setup with All Features
-- =============================================================================
-- Everything: mini.nvim, LSP, Treesitter, Git tools, and more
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
    -- Core mini.nvim library
    {
      source = "echasnovski/mini.nvim",
      branch = "stable",
    },

    -- Treesitter
    {
      source = "nvim-treesitter/nvim-treesitter",
      depends = {
        "nvim-treesitter/nvim-treesitter-textobjects",
        "JoosepAlviste/nvim-ts-context-commentstring",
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
        "hrsh7th/cmp-cmdline",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "rafamadriz/friendly-snippets",
      },
    },

    -- Git tools
    {
      source = "lewis6991/gitsigns.nvim",
    },
    {
      source = "FabijanZulj/blame.nvim",
    },

    -- UI enhancements
    {
      source = "folke/which-key.nvim",
    },
    {
      source = "folke/todo-comments.nvim",
      depends = { "nvim-lua/plenary.nvim" },
    },
    {
      source = "NvChad/nvim-colorizer.lua",
    },
    {
      source = "max397574/better-escape.nvim",
    },

    -- Colorschemes
    {
      source = "folke/tokyonight.nvim",
    },

    -- Local plugins
    {
      source = "local/profile-picker",
    },
  },
})

-- Load plugin configurations
require("plugins.mini-core")
require("plugins.mini-workflow")
require("plugins.mini-appearance")
require("plugins.treesitter")
require("plugins.lsp")
require("plugins.git-utilities")

-- Load local plugins
require("plugins.local.profile-picker").setup()

-- Try tokyonight, fallback to minicyan
pcall(vim.cmd.colorscheme, "tokyonight")
