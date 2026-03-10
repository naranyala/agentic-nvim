-- =============================================================================
-- Shared Options
-- =============================================================================

local M = {}

function M.setup(opts)
  opts = opts or {}
  
  -- Leader keys
  vim.g.mapleader = " "
  vim.g.maplocalleader = "\\"
  
  -- Basic editor
  vim.opt.number = true
  vim.opt.relativenumber = true
  vim.opt.tabstop = opts.tabstop or 2
  vim.opt.shiftwidth = opts.shiftwidth or 2
  vim.opt.expandtab = true
  vim.opt.smartindent = true
  
  -- Navigation
  vim.opt.scrolloff = opts.scrolloff or 8
  vim.opt.sidescrolloff = opts.sidescrolloff or 8
  
  -- Search
  vim.opt.ignorecase = true
  vim.opt.smartcase = true
  vim.opt.hlsearch = true
  vim.opt.incsearch = true
  
  -- Appearance
  vim.opt.wrap = false
  vim.opt.termguicolors = true
  vim.opt.signcolumn = "yes"
  
  -- Split behavior
  if opts.split then
    vim.opt.splitright = true
    vim.opt.splitbelow = true
  end
  
  -- Clipboard
  if opts.clipboard then
    vim.opt.clipboard = "unnamedplus"
  end
  
  -- Performance
  if opts.updatetime then
    vim.opt.updatetime = opts.updatetime
  end
  
  -- Disable providers
  if opts.minimal then
    vim.g.loaded_python3_provider = 0
    vim.g.loaded_ruby_provider = 0
    vim.g.loaded_perl_provider = 0
    vim.g.loaded_node_provider = 0
  end
end

return M
