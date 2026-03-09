-- =============================================================================
-- Neovim Autocommands Configuration
-- =============================================================================
-- Automatic commands for various editing scenarios
-- =============================================================================

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- =============================================================================
-- Highlight on Yank
-- =============================================================================

autocmd("TextYankPost", {
  group = augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
  end,
})

-- =============================================================================
-- Auto Resize Splits
-- =============================================================================

autocmd("VimResized", {
  group = augroup("auto_resize_splits", { clear = true }),
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})

-- =============================================================================
-- Terminal Window Settings
-- =============================================================================

autocmd("TermOpen", {
  group = augroup("terminal_settings", { clear = true }),
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = "no"
    vim.opt_local.cursorline = false
  end,
})

-- =============================================================================
-- File Type Specific Settings
-- =============================================================================

-- JSON files
autocmd("FileType", {
  group = augroup("json_settings", { clear = true }),
  pattern = "json",
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.expandtab = true
  end,
})

-- Python files
autocmd("FileType", {
  group = augroup("python_settings", { clear = true }),
  pattern = "python",
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = true
  end,
})

-- Lua files
autocmd("FileType", {
  group = augroup("lua_settings", { clear = true }),
  pattern = "lua",
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.expandtab = true
  end,
})

-- JavaScript/TypeScript files
autocmd("FileType", {
  group = augroup("javascript_settings", { clear = true }),
  pattern = { "javascript", "typescript", "typescriptreact" },
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.expandtab = true
  end,
})

-- Markdown files
autocmd("FileType", {
  group = augroup("markdown_settings", { clear = true }),
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.textwidth = 80
  end,
})

-- Git commit messages
autocmd("FileType", {
  group = augroup("gitcommit_settings", { clear = true }),
  pattern = "gitcommit",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.textwidth = 72
  end,
})

-- =============================================================================
-- Remove Trailing Whitespace on Save
-- =============================================================================

autocmd("BufWritePre", {
  group = augroup("remove_trailing_whitespace", { clear = true }),
  pattern = "*",
  callback = function()
    -- Don't remove for specific file types
    local filetype = vim.bo.filetype
    if filetype == "markdown" or filetype == "gitcommit" then
      return
    end

    -- Save current cursor position
    local pos = vim.api.nvim_win_get_cursor(0)

    -- Remove trailing whitespace
    vim.cmd([[:%s/\s\+$//e]])

    -- Restore cursor position
    vim.api.nvim_win_set_cursor(0, pos)
  end,
})

-- =============================================================================
-- Auto Create Directory
-- =============================================================================

autocmd("BufWritePre", {
  group = augroup("auto_create_dir", { clear = true }),
  callback = function()
    local file = vim.api.nvim_buf_get_name(0)
    local dir = vim.fn.fnamemodify(file, ":p:h")
    if vim.fn.isdirectory(dir) == 0 then
      vim.fn.mkdir(dir, "p")
    end
  end,
})

-- =============================================================================
-- Check Time on Focus
-- =============================================================================

autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = augroup("checktime", { clear = true }),
  callback = function()
    if vim.bo.buftype == "" then
      vim.cmd("checktime")
    end
  end,
})

-- =============================================================================
-- Auto Format on Save
-- =============================================================================

autocmd("BufWritePre", {
  group = augroup("auto_format", { clear = true }),
  callback = function()
    -- Only format if LSP is available
    if vim.fn.exists("vim.lsp.buf.format") == 1 then
      vim.lsp.buf.format({ async = false })
    end
  end,
})

-- =============================================================================
-- Wrap Comments in Text Mode
-- =============================================================================

autocmd("FileType", {
  group = augroup("wrap_comments", { clear = true }),
  pattern = { "text", "markdown", "gitcommit" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
  end,
})

-- =============================================================================
-- Unlist Quickfix Buffer
-- =============================================================================

autocmd("FileType", {
  group = augroup("unlist_quickfix", { clear = true }),
  pattern = "qf",
  callback = function()
    vim.opt_local.buflisted = false
  end,
})

-- =============================================================================
-- Highlight Cursor Line in Insert Mode
-- =============================================================================

autocmd({ "InsertEnter", "InsertLeave" }, {
  group = augroup("cursor_line_insert", { clear = true }),
  callback = function()
    vim.opt_local.cursorline = (vim.fn.mode() ~= "i")
  end,
})
