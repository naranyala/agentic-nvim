-- =============================================================================
-- TPope Classic Config - Single File
-- =============================================================================
-- Classic vim plugins with oil.nvim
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
vim.opt.splitright = true
vim.opt.splitbelow = true

require("lazy").setup({
  { "folke/tokyonight.nvim", lazy = false, priority = 1000, config = function() vim.cmd.colorscheme("tokyonight") end },
  { "tpope/vim-surround", lazy = false },
  { "tpope/vim-commentary", lazy = false, keys = { { "gc", mode = { "n", "v" } } } },
  { "tpope/vim-fugitive", cmd = { "Git", "Gdiff", "Gblame", "Glog", "Gstatus" } },
  { "tpope/vim-rsi", lazy = false },
  { "tpope/vim-unimpaired", lazy = false },
  { "tpope/vim-repeat", lazy = false },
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
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
    },
    config = function() require("telescope").setup() end,
  },
  {
    "neovim/nvim-lspconfig",
    dependencies = { "williamboman/mason.nvim", "williamboman/mason-lspconfig.nvim" },
    config = function()
      require("mason").setup()
      require("mason-lspconfig").setup()
      require("lspconfig").lua_ls.setup()
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
      vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover" })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({ ensure_installed = { "lua", "vim", "vimdoc" }, highlight = { enable = true } })
    end,
  },
  { "nvim-lualine/lualine.nvim", config = function() require("lualine").setup({ options = { theme = "tokyonight" } }) end },
}, { defaults = { lazy = true }, install = { colorscheme = { "tokyonight" } }, checker = { enabled = false }, change_detection = { notify = false } })
