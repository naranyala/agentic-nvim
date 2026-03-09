-- =============================================================================
-- Neovim Configuration Loader
-- =============================================================================
-- Modular config system - loads profile-specific configuration
-- =============================================================================

local M = {}

-- Get the current profile name from file or default
function M.get_profile()
  local config_dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h:h")
  local profile_file = config_dir .. "/.nvim_profile"

  if vim.fn.filereadable(profile_file) == 1 then
    local file = io.open(profile_file, "r")
    if file then
      local profile = file:read("*all"):gsub("%s+", "")
      file:close()
      return profile
    end
  end

  return "system"  -- Default to system profile
end

-- Get the profile directory path
function M.get_profile_dir()
  local config_dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h:h")
  return config_dir .. "/lua/profiles/" .. M.get_profile()
end

-- Check if a profile exists
function M.profile_exists(profile_name)
  local config_dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h:h")
  local profile_dir = config_dir .. "/lua/profiles/" .. profile_name
  return vim.fn.isdirectory(profile_dir) == 1
end

-- List all available profiles
function M.list_profiles()
  local config_dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h:h")
  local profiles_dir = config_dir .. "/lua/profiles/"
  local profiles = {}

  local handle = vim.loop.fs_scandir(profiles_dir)
  if handle then
    while true do
      local name, type = vim.loop.fs_scandir_next(handle)
      if not name then break end
      if type == "directory" or (type == nil and vim.fn.isdirectory(profiles_dir .. name) == 1) then
        table.insert(profiles, name)
      end
    end
  end

  return profiles
end

-- Load a specific profile's configuration
function M.load_profile(profile_name)
  if not M.profile_exists(profile_name) then
    if vim.notify then
      vim.notify("Profile not found: " .. profile_name, vim.log.levels.ERROR)
    end
    return false
  end

  -- Load the profile's init.lua
  local profile_init = M.get_profile_dir() .. "/init.lua"
  if vim.fn.filereadable(profile_init) == 1 then
    dofile(profile_init)
    if vim.notify then
      vim.notify("Loaded profile: " .. profile_name, vim.log.levels.INFO)
    end
    return true
  else
    if vim.notify then
      vim.notify("Profile init.lua not found: " .. profile_name, vim.log.levels.ERROR)
    end
    return false
  end
end

-- Switch to a different profile (requires restart)
function M.switch_profile(profile_name)
  if not M.profile_exists(profile_name) then
    if vim.notify then
      vim.notify("Profile not found: " .. profile_name, vim.log.levels.ERROR)
    end
    return false
  end

  -- Save profile to file for next launch
  local config_dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h:h")
  local profile_file = config_dir .. "/.nvim_profile"

  local file = io.open(profile_file, "w")
  if file then
    file:write(profile_name)
    file:close()
    if vim.notify then
      vim.notify("Profile switched to '" .. profile_name .. "'. Restart Neovim to apply.", vim.log.levels.INFO)
    end
    return true
  end

  return false
end

-- Initialize the configuration loader
function M.setup()
  local profile_name = M.get_profile()

  -- Load the profile
  if M.profile_exists(profile_name) then
    M.load_profile(profile_name)
  else
    if vim.notify then
      vim.notify("Profile '" .. profile_name .. "' not found, using fallback", vim.log.levels.WARN)
    end
    if M.profile_exists("system") then
      M.load_profile("system")
    end
  end
end

return M
