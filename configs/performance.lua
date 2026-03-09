-- =============================================================================
-- Performance Config - Single File
-- =============================================================================
-- Optimized for speed with oil.nvim
-- =============================================================================

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.scrolloff = 8
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 500
vim.opt.timeoutlen = 500

vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_node_provider = 0

require("lazy").setup({
  { "EdenEast/nightfox.nvim", lazy = false, priority = 1000, config = function() vim.cmd.colorscheme("nightfox") end },
  {
    "stevearc/oil.nvim",
    keys = { { "<leader>e", "<cmd>Oil<cr>", desc = "Open oil" } },
    config = function()
      require("oil").setup({
        default_file_explorer = true,
        skip_confirm_for_simple_edits = true,
        view_options = { show_hidden = true, is_hidden_file = function(name) return name:match("^\\.") ~= nil end },
      })
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    lazy = true,
    cmd = "Telescope",
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
    },
    config = function()
      require("telescope").setup({ defaults = { file_ignore_patterns = { "node_modules", ".git", "dist", "build" }, cache_picker = { num_pickers = 1 } } })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    lazy = true,
    ft = { "lua", "python", "javascript", "typescript" },
    dependencies = { "williamboman/mason.nvim", "williamboman/mason-lspconfig.nvim" },
    config = function()
      require("mason").setup()
      require("mason-lspconfig").setup({ ensure_installed = { "lua_ls" } })
      require("lspconfig").lua_ls.setup()
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
      vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover" })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = true,
    event = "BufReadPost",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({ ensure_installed = { "lua", "vim", "vimdoc" }, highlight = { enable = true } })
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    lazy = true,
    event = "VeryLazy",
    config = function()
      require("lualine").setup({ options = { theme = "nightfox", icons_enabled = false, component_separators = "", section_separators = "" }, sections = { lualine_a = { "mode" }, lualine_b = { "branch", "diff" }, lualine_c = { { "filename", path = 1 } }, lualine_x = { "filetype" }, lualine_y = { "progress" }, lualine_z = { "location" } } })
    end,
  },
  {
    "lewis6991/gitsigns.nvim",
    lazy = true,
    event = "BufReadPost",
    config = function()
      require("gitsigns").setup({ signs = { add = { text = "+" }, change = { text = "~" }, delete = { text = "_" }, topdelete = { text = "‾" }, changedelete = { text = "~" } } })
    end,
  },
}, { defaults = { lazy = true }, install = { colorscheme = { "nightfox" } }, checker = { enabled = false }, change_detection = { enabled = false }, performance = { rtp = { disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin", "netrwPlugin", "rrhelper", "spellfile_plugin", "matchit" } }, cache = { enabled = true } } })
