-- =============================================================================
-- Neovim Configuration - Config Picker
-- =============================================================================
-- Pick one of the available single-file configs
-- =============================================================================

-- Available configs in ./configs/
local available_configs = {
  "minimal",       -- Bare essentials, fast startup
  "balanced",      -- Middle ground, good for most users
  "ide",           -- Full-featured IDE experience
  "tpope-classic", -- Classic vim plugins by tpope
  "performance",   -- Optimized for speed
}

-- Get config from environment variable or use default
local config_name = vim.env.NVIM_CONFIG or "balanced"

-- Validate config exists
local config_path = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h") .. "/configs/" .. config_name .. ".lua"
if vim.fn.filereadable(config_path) == 0 then
  vim.notify("Config not found: " .. config_name .. ".lua", vim.log.levels.ERROR)
  vim.notify("Available configs: " .. table.concat(available_configs, ", "), vim.log.levels.WARN)
  config_name = "balanced"
  config_path = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h") .. "/configs/" .. config_name .. ".lua"
end

-- Load the selected config
vim.notify("Loading config: " .. config_name .. ".lua", vim.log.levels.INFO)
dofile(config_path)
