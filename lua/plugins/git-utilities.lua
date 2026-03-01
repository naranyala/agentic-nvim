-- =============================================================================
-- Git and Additional Utilities
-- =============================================================================
-- Git integration and quality of life plugins
-- =============================================================================

-- =============================================================================
-- Gitsigns - Git signs in gutter
-- =============================================================================
require("gitsigns").setup({
  signs = {
    add = { text = "│" },
    change = { text = "│" },
    delete = { text = "_" },
    topdelete = { text = "‾" },
    changedelete = { text = "~" },
    untracked = { text = "┆" },
  },
  signcolumn = true,
  numhl = false,
  linehl = false,
  word_diff = false,
  watch_gitdir = {
    interval = 1000,
    follow_files = true,
  },
  attach_to_untracked = true,
  current_line_blame = false,
  current_line_blame_opts = {
    virt_text = true,
    virt_text_pos = "eol",
    delay = 1000,
    ignore_whitespace = false,
  },
  current_line_blame_formatter = "<author>, <author_time:%Y-%m-%d> - <summary>",
  sign_priority = 6,
  update_debounce = 100,
  status_formatter = nil,
  max_file_length = 40000,
  preview_config = {
    border = "rounded",
    style = "minimal",
    relative = "cursor",
    row = 0,
    col = 1,
  },
})

-- =============================================================================
-- Which-key - Keybinding popup
-- =============================================================================
require("which-key").setup({
  plugins = {
    marks = true,
    registers = true,
    spelling = {
      enabled = true,
      suggestions = 20,
    },
    presets = {
      operators = true,
      motions = true,
      text_objects = true,
      windows = true,
      nav = true,
      z = true,
      g = true,
    },
  },
  win = {
    border = "rounded",
    padding = { 2, 2, 2, 2 },
  },
  layout = {
    height = { min = 4, max = 25 },
    width = { min = 20, max = 50 },
    spacing = 3,
    align = "left",
  },
  show_help = true,
  show_keys = true,
})

-- Register keymaps with which-key
local wk = require("which-key")
wk.add({
  { "<leader>b", group = "Buffer" },
  { "<leader>c", group = "Code" },
  { "<leader>d", group = "Debug" },
  { "<leader>f", group = "File/Search" },
  { "<leader>g", group = "Git" },
  { "<leader>h", group = "Help" },
  { "<leader>m", group = "Mini Map/Tools" },
  { "<leader>p", group = "Profile" },
  { "<leader>s", group = "Session" },
  { "<leader>u", group = "UI Toggle" },
  { "<leader>w", group = "Window/Write" },
  { "<leader>x", group = "Diagnostics" },
  { "gs", group = "Surround" },
  { "g", group = "Go/Global" },
  { "[", group = "Previous" },
  { "]", group = "Next" },
  { "z", group = "Fold" },
})

-- =============================================================================
-- Todo Comments
-- =============================================================================
require("todo-comments").setup({
  signs = true,
  sign_priority = 8,
  keywords = {
    FIX = {
      icon = " ",
      color = "error",
      alt = { "FIXME", "BUG", "FIXIT", "ISSUE" },
    },
    TODO = { icon = " ", color = "info" },
    HACK = { icon = " ", color = "warning" },
    WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
    PERF = { icon = " ", color = "default", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
    NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
    TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
  },
  gui_style = {
    fg = "NONE",
    bg = "BOLD",
  },
  merge_keywords = true,
  highlight = {
    multiline = true,
    multiline_pattern = "^.",
    multiline_context = 10,
    before = "",
    keyword = "wide",
    after = "fg",
    pattern = [[.*<(KEYWORDS)\s*:]],
    comments_only = true,
    max_line_len = 400,
    exclude = {},
  },
  search = {
    command = "rg",
    args = {
      "--color=never",
      "--no-heading",
      "--with-filename",
      "--line-number",
      "--column",
    },
    pattern = [[\b(KEYWORDS):]],
  },
})

-- =============================================================================
-- Colorizer
-- =============================================================================
require("colorizer").setup({
  filetypes = { "*" },
  user_default_options = {
    RGB = true,
    RRGGBB = true,
    names = true,
    RRGGBBAA = true,
    AARRGGBB = true,
    rgb_fn = true,
    hsl_fn = true,
    css = true,
    css_fn = true,
    mode = "virtualtext",
    tailwind = true,
    always_update = true,
  },
})

-- =============================================================================
-- Better Escape
-- =============================================================================
require("better_escape").setup({
  mapping = { "jk", "kj", "jj" },
  timeout = 200,
  default_mappings = false,
  keys = "jki",
})

-- =============================================================================
-- Blame.nvim (Git blame in virtual text)
-- =============================================================================
require("blame").setup({
  date_format = "%Y-%m-%d %H:%M",
  time_format = "",
  position = "right_align",
  highlight = {
    fg = "#808080",
    bg = nil,
    style = "italic",
  },
  max_message_width = 80,
  timeout = 1000,
  virtual_text = true,
  use_git_email = false,
  keymaps = {
    show_blame_line = "<leader>gb",
    toggle_blame = "<leader>gB",
  },
})
