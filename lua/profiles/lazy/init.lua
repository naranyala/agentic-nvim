-- =============================================================================
-- Lazy Profile - Ultra Minimal Configuration
-- =============================================================================
-- Bare minimum setup for quick editing without any plugins
-- =============================================================================

-- Basic options only
local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true
opt.termguicolors = true
opt.background = "dark"
opt.clipboard = "unnamedplus"
opt.mouse = "a"
opt.wrap = false
opt.signcolumn = "yes"
opt.cursorline = true

-- Basic keymaps
local map = vim.keymap.set
vim.g.mapleader = " "

map("n", "<leader>w", "<cmd>w<CR>")
map("n", "<leader>q", "<cmd>q<CR>")
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")
map("n", "<leader>sh", "<cmd>nohlsearch<CR>")

-- No plugins, no mini.deps setup
-- This is pure Neovim with sensible defaults
