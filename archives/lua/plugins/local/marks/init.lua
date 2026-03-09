-- =============================================================================
-- Marks Plugin - Persistent File Marks per Project
-- =============================================================================
-- Save and restore file positions persistently, organized by project
-- Features:
--   - Auto-detect project from git or directory
--   - Persistent storage (JSON)
--   - Smart project detection
--   - Mini.pick integration
--   - Auto-save on exit
-- =============================================================================

local M = {}

-- Default configuration
local config = {
  -- Storage directory (inside stdpath("data"))
  storage_dir = "marks",
  -- Auto-save marks on exit
  auto_save = true,
  -- Maximum marks per project
  max_marks = 100,
  -- Auto-highlight on jump (timeout in ms, 0 to disable)
  highlight_timeout = 2000,
}

-- Current state
local marks = {}
local current_project = nil

-- =============================================================================
-- Project Detection
-- =============================================================================

-- Get project name from current directory
local function get_project_name()
  local cwd = vim.fn.getcwd()
  
  -- Try to find git root
  local git_dir = vim.fn.finddir(".git", cwd .. ";")
  if git_dir ~= "" then
    -- Use git directory name as project
    local project = git_dir:match("([^/]+)$")
    if project and project ~= ".git" then
      return project
    end
  end
  
  -- Fallback: use last directory name
  local project = cwd:match("([^/]+)$")
  return project or "default"
end

-- =============================================================================
-- Storage Functions
-- =============================================================================

-- Get storage path for current project
local function get_storage_path()
  if not current_project then
    current_project = get_project_name()
  end
  
  local storage_dir = vim.fn.stdpath("data") .. "/" .. config.storage_dir
  vim.fn.mkdir(storage_dir, "p")
  
  return storage_dir .. "/" .. current_project .. ".json"
end

-- Load marks from disk
local function load_marks()
  local path = get_storage_path()
  local file = io.open(path, "r")
  
  if file then
    local content = file:read("*all")
    file:close()
    
    local ok, data = pcall(vim.json.decode, content)
    if ok and type(data) == "table" then
      marks = data
      return true
    end
  end
  
  marks = {}
  return false
end

-- Save marks to disk
local function save_marks()
  local path = get_storage_path()
  
  local ok, encoded = pcall(vim.json.encode, marks)
  if not ok then
    return false
  end
  
  local file = io.open(path, "w")
  if file then
    file:write(encoded)
    file:close()
    return true
  end
  
  return false
end

-- Trim marks to max limit (keep newest)
local function trim_marks()
  if #marks > config.max_marks then
    -- Sort by timestamp (newest first)
    table.sort(marks, function(a, b)
      return (a.timestamp or 0) > (b.timestamp or 0)
    end)
    
    -- Remove oldest marks
    while #marks > config.max_marks do
      table.remove(marks)
    end
  end
end

-- =============================================================================
-- Utility Functions
-- =============================================================================

-- Format mark for display
local function format_mark(mark)
  local filename = mark.file
  if filename then
    filename = filename:match("([^/]+)$") or filename
  else
    filename = "[unknown]"
  end
  
  local line = mark.line or 1
  local col = mark.col or 0
  local note = mark.note and (" - " .. mark.note) or ""
  local time = ""
  
  if mark.timestamp then
    local diff = os.time() - mark.timestamp
    if diff < 60 then
      time = " (" .. diff .. "s ago)"
    elseif diff < 3600 then
      time = " (" .. math.floor(diff / 60) .. "m ago)"
    elseif diff < 86400 then
      time = " (" .. math.floor(diff / 3600) .. "h ago)"
    end
  end
  
  return string.format("%s:%d:%d%s%s", filename, line, col, note, time)
end

-- Safe notify function
local function notify(msg, level)
  level = level or vim.log.levels.INFO
  if vim.notify then
    vim.notify(msg, level)
  else
    print(msg)
  end
end

-- =============================================================================
-- Public API
-- =============================================================================

-- Add a mark at current position
---@param note string|nil Optional note for the mark
function M.add(note)
  local bufnr = vim.api.nvim_get_current_buf()
  local filename = vim.api.nvim_buf_get_name(bufnr)
  
  if filename == "" or filename == nil then
    notify("Cannot mark unnamed buffer", vim.log.levels.WARN)
    return false
  end
  
  local pos = vim.api.nvim_win_get_cursor(0)
  
  local mark = {
    file = filename,
    line = pos[1],
    col = pos[2],
    timestamp = os.time(),
    note = note,
  }
  
  -- Load existing marks
  load_marks()
  
  -- Check if mark already exists for this file/line
  for i, m in ipairs(marks) do
    if m.file == filename and m.line == mark.line then
      -- Update existing mark
      marks[i] = mark
      save_marks()
      notify("✓ Updated mark: " .. format_mark(mark))
      return true
    end
  end
  
  -- Add new mark at beginning
  table.insert(marks, 1, mark)
  trim_marks()
  save_marks()
  
  notify("✓ Mark saved: " .. format_mark(mark))
  return true
end

-- Remove mark for current file/position
function M.remove()
  local bufnr = vim.api.nvim_get_current_buf()
  local filename = vim.api.nvim_buf_get_name(bufnr)
  local pos = vim.api.nvim_win_get_cursor(0)
  
  load_marks()
  
  for i, mark in ipairs(marks) do
    if mark.file == filename and mark.line == pos[1] then
      table.remove(marks, i)
      save_marks()
      notify("✓ Mark removed")
      return true
    end
  end
  
  notify("No mark at current position", vim.log.levels.WARN)
  return false
end

-- Jump to mark for current file
function M.jump()
  local filename = vim.api.nvim_buf_get_name(0)
  load_marks()
  
  for _, mark in ipairs(marks) do
    if mark.file == filename then
      vim.api.nvim_win_set_cursor(0, { mark.line, mark.col })
      
      -- Highlight the line
      if config.highlight_timeout > 0 then
        vim.fn.clearmatches()
        vim.fn.matchadd("Search", "\\%" .. mark.line .. "l")
        vim.defer_fn(function()
          vim.fn.clearmatches()
        end, config.highlight_timeout)
      end
      
      notify("✓ Jumped to: " .. format_mark(mark))
      return true
    end
  end
  
  notify("No mark for this file", vim.log.levels.WARN)
  return false
end

-- Go to specific mark (used by picker)
function M.go_to(mark)
  if not mark or not mark.file then
    return false
  end
  
  -- Check if file exists
  if vim.fn.filereadable(mark.file) == 0 then
    notify("File not found: " .. mark.file, vim.log.levels.WARN)
    return false
  end
  
  -- Open file
  vim.cmd("edit " .. vim.fn.fnameescape(mark.file))
  
  -- Jump to position
  vim.api.nvim_win_set_cursor(0, { mark.line, mark.col })
  
  -- Highlight the line
  if config.highlight_timeout > 0 then
    vim.fn.clearmatches()
    vim.fn.matchadd("Search", "\\%" .. mark.line .. "l")
    vim.defer_fn(function()
      vim.fn.clearmatches()
    end, config.highlight_timeout)
  end
  
  notify("✓ Jumped to: " .. format_mark(mark))
  return true
end

-- List all marks with picker
function M.list()
  load_marks()
  
  if #marks == 0 then
    notify("No marks saved for project: " .. (current_project or "unknown"))
    return
  end
  
  -- Try to use mini.pick
  local ok, pick = pcall(require, "mini.pick")
  
  if ok then
    -- Create items for picker
    local items = {}
    for i, mark in ipairs(marks) do
      table.insert(items, {
        mark = mark,
        text = format_mark(mark),
      })
    end
    
    local source = {
      items = items,
      name = "Marks",
      choose = function(item)
        if item and item.mark then
          M.go_to(item.mark)
        end
      end,
      show = function(item)
        return item.text
      end,
      preview = function(item, ctx)
        if not item or not item.mark then
          return nil
        end
        
        local mark = item.mark
        if vim.fn.filereadable(mark.file) == 0 then
          return nil
        end
        
        -- Read file and show context around the mark
        local lines = {}
        local file = io.open(mark.file, "r")
        if file then
          local i = 0
          for line in file:lines() do
            i = i + 1
            if i >= mark.line - 3 and i <= mark.line + 3 then
              local prefix = (i == mark.line) and "▶ " or "  "
              table.insert(lines, prefix .. line)
            end
          end
          file:close()
        end
        
        return {
          text = lines,
          type = "text",
        }
      end,
    }
    
    pick.start({
      source = source,
      window = {
        config = {
          border = "rounded",
          height = 15,
          width = 80,
          row = 5,
          col = 0,
        },
        preview = {
          border = "rounded",
          height = 10,
          width = 60,
        },
      },
    })
  else
    -- Fallback to vim.ui.select
    local items = {}
    for i, mark in ipairs(marks) do
      table.insert(items, format_mark(mark))
    end
    
    vim.ui.select(items, {
      prompt = "Select mark:",
    }, function(choice, idx)
      if choice and marks[idx] then
        M.go_to(marks[idx])
      end
    end)
  end
end

-- Clear all marks for current project
function M.clear()
  marks = {}
  save_marks()
  notify("✓ All marks cleared for project: " .. (current_project or "unknown"))
end

-- Show marks for current project
function M.show()
  load_marks()
  
  if #marks == 0 then
    notify("No marks for project: " .. (current_project or "unknown"))
    return
  end
  
  local lines = {
    "Marks for project: " .. current_project,
    string.rep("=", 50),
  }
  
  for i, mark in ipairs(marks) do
    table.insert(lines, string.format("%2d. %s", i, format_mark(mark)))
  end
  
  -- Show in floating window
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  
  local height = math.min(#lines + 2, 20)
  local width = 80
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)
  
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    border = "rounded",
    style = "minimal",
  })
  
  vim.api.nvim_buf_set_keymap(buf, "n", "q", "<cmd>close<CR>", { noremap = true, silent = true })
  vim.api.nvim_buf_set_keymap(buf, "n", "<Esc>", "<cmd>close<CR>", { noremap = true, silent = true })
end

-- Refresh marks (reload from disk)
function M.refresh()
  current_project = get_project_name()
  load_marks()
  notify("Refreshed marks for project: " .. current_project)
end

-- =============================================================================
-- Setup and Autocommands
-- =============================================================================

function M.setup(user_config)
  -- Merge user config with defaults
  config = vim.tbl_deep_extend("force", config, user_config or {})
  
  -- Initialize project and load marks
  current_project = get_project_name()
  load_marks()
  
  -- Auto-save on exit
  if config.auto_save then
    vim.api.nvim_create_autocmd("VimLeavePre", {
      callback = function()
        save_marks()
      end,
    })
  end
  
  -- Refresh marks when directory changes
  vim.api.nvim_create_autocmd("DirChanged", {
    callback = function()
      current_project = get_project_name()
      load_marks()
    end,
  })
  
  -- Create user commands
  vim.api.nvim_create_user_command("MarksAdd", function(opts)
    M.add(opts.args ~= "" and opts.args or nil)
  end, {
    nargs = "?",
    desc = "Add mark at current position",
    complete = "file",
  })
  
  vim.api.nvim_create_user_command("MarksRemove", function()
    M.remove()
  end, { desc = "Remove mark for current file" })
  
  vim.api.nvim_create_user_command("MarksJump", function()
    M.jump()
  end, { desc = "Jump to mark for current file" })
  
  vim.api.nvim_create_user_command("MarksList", function()
    M.list()
  end, { desc = "List all marks" })
  
  vim.api.nvim_create_user_command("MarksClear", function()
    M.clear()
  end, { desc = "Clear all marks" })
  
  vim.api.nvim_create_user_command("MarksShow", function()
    M.show()
  end, { desc = "Show marks for current project" })
  
  vim.api.nvim_create_user_command("MarksRefresh", function()
    M.refresh()
  end, { desc = "Refresh marks from disk" })
  
  notify("Marks plugin loaded for project: " .. current_project)
end

return M
