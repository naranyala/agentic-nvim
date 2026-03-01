-- =============================================================================
-- Neovim Configuration - Main Entry Point
-- =============================================================================
-- Pure mini.nvim-based configuration with mini.deps for plugin management
-- =============================================================================

-- =============================================================================
-- Bootstrap mini.nvim
-- =============================================================================
local mini_path = vim.fn.stdpath("data") .. "/site/pack/deps/start/mini.nvim"

-- Install mini.nvim if not present
if not vim.uv.fs_stat(mini_path) then
  vim.notify("Installing mini.nvim...", vim.log.levels.INFO)
  
  -- Create directory
  vim.fn.mkdir(vim.fn.fnamemodify(mini_path, ":p:h"), "p")
  
  -- Clone repository
  local cmd = {
    "git",
    "clone",
    "--filter=blob:none",
    "--branch",
    "stable",
    "--depth",
    "1",
    "https://github.com/echasnovski/mini.nvim",
    mini_path,
  }
  
  local result = vim.fn.system(cmd)
  if vim.v.shell_error ~= 0 then
    vim.notify("Failed to install mini.nvim: " .. result, vim.log.levels.ERROR)
    return
  end
  
  vim.notify("mini.nvim installed successfully!", vim.log.levels.INFO)
end

-- Add mini.nvim to runtime path
vim.opt.rtp:prepend(mini_path)

-- Note: mini.nvim doesn't have a main module file
-- Individual modules are loaded as needed (e.g., require('mini.icons'))
-- The pack/*/start/ directory ensures they're available

-- =============================================================================
-- Load Configuration Loader
-- =============================================================================
local loader_ok, loader = pcall(require, "config.loader")
if not loader_ok then
  vim.notify("Failed to load config.loader: " .. loader, vim.log.levels.ERROR)
  return
end

loader.setup()
