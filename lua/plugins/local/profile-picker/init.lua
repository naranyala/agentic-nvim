-- =============================================================================
-- Profile Picker Plugin
-- =============================================================================
-- Fuzzy search and switch between Neovim profiles using mini.pick
-- =============================================================================

local M = {}

-- Get config directory
local function get_config_dir()
  return vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h:h:h")
end

-- Get profiles directory
local function get_profiles_dir()
  return get_config_dir() .. "/lua/profiles/"
end

-- List all available profiles
function M.list_profiles()
  local profiles_dir = get_profiles_dir()
  local profiles = {}

  local handle = vim.loop.fs_scandir(profiles_dir)
  if handle then
    while true do
      local name, type = vim.loop.fs_scandir_next(handle)
      if not name then break end
      if type == "directory" or (type == nil and vim.fn.isdirectory(profiles_dir .. name) == 1) then
        -- Check if profile has init.lua
        if vim.fn.filereadable(profiles_dir .. name .. "/init.lua") == 1 then
          table.insert(profiles, name)
        end
      end
    end
  end

  table.sort(profiles)
  return profiles
end

-- Get current profile
function M.get_current_profile()
  local config_dir = get_config_dir()
  local profile_file = config_dir .. "/.nvim_profile"

  if vim.fn.filereadable(profile_file) == 1 then
    local file = io.open(profile_file, "r")
    if file then
      local profile = file:read("*all"):gsub("%s+", "")
      file:close()
      return profile
    end
  end

  return "default"
end

-- Switch to a profile
function M.switch_profile(profile_name)
  local config_dir = get_config_dir()
  local profile_file = config_dir .. "/.nvim_profile"

  local profiles_dir = get_profiles_dir()
  if vim.fn.isdirectory(profiles_dir .. profile_name) == 0 then
    vim.notify("Profile not found: " .. profile_name, vim.log.levels.ERROR)
    return false
  end

  -- Save profile to file
  local file = io.open(profile_file, "w")
  if file then
    file:write(profile_name)
    file:close()
    vim.notify("Profile switched to '" .. profile_name .. "'. Restart Neovim to apply.", vim.log.levels.INFO)
    return true
  end

  return false
end

-- Open profile picker with mini.pick
function M.pick_profile()
  local profiles = M.list_profiles()
  local current = M.get_current_profile()

  -- Create items for picker
  local items = {}
  for _, profile in ipairs(profiles) do
    local is_current = profile == current
    table.insert(items, {
      text = profile,
      is_current = is_current,
    })
  end

  -- Use mini.pick to show profiles
  local pickers = require("mini.pick")

  local source = {
    items = items,
    name = "Profiles",
    choose = function(item)
      if item then
        M.switch_profile(item.text)
      end
    end,
    show = function(item)
      local status = item.is_current and " [current]" or ""
      return item.text .. status
    end,
    highlight = function(buf_id, item, match)
      if not match then return end

      -- Highlight the profile name
      vim.api.nvim_buf_set_extmark(buf_id, vim.api.nvim_create_namespace("profile_picker"), 0, 0, {
        end_line = 1,
        end_col = #item.text,
        hl_group = item.is_current and "MiniPickPreviewLine" or "Normal",
      })
    end,
  }

  pickers.start({
    source = source,
    window = {
      config = {
        border = "rounded",
        height = 15,
        width = 60,
        row = 5,
        col = 0,
      },
    },
  })
end

-- Open profile picker with preview
function M.pick_profile_with_preview()
  local profiles = M.list_profiles()
  local current = M.get_current_profile()
  local config_dir = get_config_dir()
  local profiles_dir = get_profiles_dir()

  -- Create items with preview
  local items = {}
  for _, profile in ipairs(profiles) do
    local profile_init = profiles_dir .. profile .. "/init.lua"
    local is_current = profile == current

    table.insert(items, {
      profile = profile,
      is_current = is_current,
      path = profile_init,
    })
  end

  local pickers = require("mini.pick")

  local source = {
    items = items,
    name = "Profiles",
    choose = function(item)
      if item then
        M.switch_profile(item.profile)
      end
    end,
    show = function(item)
      local status = item.is_current and " ● " or " ○ "
      return status .. item.profile
    end,
    preview = function(item, _)
      if not item then return end

      -- Read the profile init.lua file
      local file = io.open(item.path, "r")
      if not file then return end

      local content = file:read("*all")
      file:close()

      -- Split into lines
      local lines = {}
      for line in content:gmatch("[^\n]*") do
        table.insert(lines, line)
      end

      return {
        text = lines,
        type = "text",
      }
    end,
  }

  pickers.start({
    source = source,
    window = {
      config = {
        border = "rounded",
        height = 15,
        width = 60,
        row = 5,
        col = 0,
      },
      preview = {
        border = "rounded",
        height = 20,
        width = 80,
      },
    },
  })
end

-- Setup function
function M.setup()
  -- Create user command
  vim.api.nvim_create_user_command("ProfilePicker", function()
    M.pick_profile_with_preview()
  end, { desc = "Open profile picker" })

  -- Create keymap
  vim.keymap.set("n", "<leader>pp", function()
    M.pick_profile_with_preview()
  end, { desc = "Pick profile" })

  vim.keymap.set("n", "<leader>pc", function()
    local current = M.get_current_profile()
    vim.notify("Current profile: " .. current, vim.log.levels.INFO)
  end, { desc = "Show current profile" })
end

return M
