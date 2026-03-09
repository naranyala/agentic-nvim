-- =============================================================================
-- Oil.nvim Configuration
-- =============================================================================
-- File explorer that lets you edit your filesystem like a buffer
-- NOTE: This is the ONLY file explorer enabled. mini.files is NOT loaded.
-- =============================================================================

-- Load oil.nvim
local oil = require("oil")

oil.setup({
  -- Oil will take over directory buffers (e.g. `vim .` or `:e src/`)
  default_file_explorer = true,
  
  -- Explicitly disable netrw as default explorer (oil handles this)
  skip_confirm_for_default_explorer = true,
  
  -- Hide hidden files by default
  hide_dotfiles = false,
  
  -- Exclude directories from being listed
  exclude_dirs = {
    "%.git",
    "%.hg",
    "%.svn",
    "__pycache__",
    "node_modules",
    "%.venv",
  },
  
  -- Exclude file patterns
  exclude_files = {
    "%.pyc$",
    "%.pyo$",
    "%.o$",
    "%.so$",
  },
  
  -- Keymaps in oil buffer
  keymaps = {
    ["g?"] = "actions.show_help",
    ["<CR>"] = "actions.select",
    ["<C-s>"] = { "actions.select", opts = { vertical = true } },
    ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
    ["<C-t>"] = { "actions.select", opts = { tab = true } },
    ["<C-p>"] = "actions.preview",
    ["<C-c>"] = "actions.close",
    ["<C-l>"] = "actions.refresh",
    ["-"] = "actions.parent",
    ["_"] = "actions.open_cwd",
    ["`"] = "actions.cd",
    ["~"] = { "actions.cd", opts = { scope = "tab" } },
    ["gs"] = "actions.change_sort",
    ["gx"] = "actions.open_external",
    ["g."] = "actions.toggle_hidden",
    ["g\\"] = "actions.toggle_trash",
  },
  
  -- Use floating preview window
  use_default_keymaps = false,
  
  -- View options
  view_options = {
    -- Show hidden files
    is_hidden_file = function(name, bufnr)
      local m = name:match("^%.")
      return m ~= nil
    end,
    -- Custom sort order
    sort = {
      "type",
      "name",
    },
  },
  
  -- Preview window options
  preview = {
    width = 60,
    height = 20,
    border = "rounded",
  },
  
  -- Window options for oil buffer
  win_options = {
    wrap = false,
    signcolumn = "no",
    cursorcolumn = false,
    foldcolumn = "0",
    list = false,
    linebreak = false,
    relativenumber = false,
    number = false,
  },
  
  -- Cleanup oil buffers on close
  cleanup_delay_ms = 2000,
  
  -- Lint for renamed files
  lint_on_save = true,
  
  -- Refresh oil after file operations
  refresh_on_save = true,
})

-- Keymap to open oil in current directory
vim.keymap.set("n", "<leader>e", function()
  oil.open()
end, { desc = "Open file explorer" })

-- Keymap to open oil for current file's directory
vim.keymap.set("n", "<leader>E", function()
  oil.open(vim.fn.expand("%:p:h"))
end, { desc = "Open explorer for current dir" })

-- Toggle hidden files
vim.keymap.set("n", "<leader>eh", function()
  oil.toggle_hidden()
end, { desc = "Toggle hidden files" })
