-- =============================================================================
-- Mini.nvim Workflow Modules Configuration
-- =============================================================================
-- File navigation, picking, sessions, and general workflow enhancements
-- =============================================================================

-- =============================================================================
-- Mini Files - File system navigation
-- =============================================================================
require("mini.files").setup({
  content = {
    filter = nil,
    sort = nil,
  },
  mappings = {
    close = "q",
    go_in = "l",
    go_in_plus = "L",
    go_out = "h",
    go_out_plus = "H",
    mark = "m",
    mark_goto = "'",
    mark_invert = "i",
    mark_toggle = "t",
    reset = "<BS>",
    reveal_cwd = ".",
    show_help = "g?",
    synchronize = "=",
    trim_left = "<",
    trim_right = ">",
  },
  options = {
    use_as_default_explorer = true,
    window = {
      preview = true,
      width_focus = 40,
      width_nofocus = 20,
      width_preview = 60,
    },
  },
})

-- Keymap to open mini.files
vim.keymap.set("n", "<leader>e", MiniFiles.open, { desc = "Open file explorer" })
vim.keymap.set("n", "<leader>E", function()
  MiniFiles.open(vim.api.nvim_buf_get_name(0))
end, { desc = "Open explorer for current file" })

-- =============================================================================
-- Mini Pick - Fuzzy finder
-- =============================================================================
require("mini.pick").setup({
  mappings = {
    close = "<C-c>",
    select = "<CR>",
    select_in_op = "o",
    mark = "m",
    mark_all = "M",
    mark_invert = "i",
    mark_toggle = "t",
    move_down = "<C-j>",
    move_down_many = "<C-d>",
    move_first = "gg",
    move_last = "G",
    move_up = "<C-k>",
    move_up_many = "<C-u>",
    next_source = ">",
    previous_source = "<",
    choose_marked = "<C-m>",
    choose_query = "<C-e>",
    choose_random = "<C-r>",
    delete_marked = "<C-x>",
    help = "g?",
    insert_id = "<C-i>",
    insert_alphabet = "<C-a>",
    insert_non_id = "<C-n>",
    insert_non_alphabet = "<C-b>",
    reorder = "r",
    reorder_marked = "R",
    show = "s",
    show_all = "S",
    start = "/",
    toggle_ignore = "<C-h>",
    toggle_menu = "<C-t>",
  },
  options = {
    auto_preview = true,
    max_marks = 100,
    max_lines = 10000,
    query_display = {
      delay = 50,
      hl_group = "MiniPickPrompt",
    },
    menu_display = {
      delay = 100,
      hl_group = "MiniPickPrompt",
    },
    source = {
      name = "default",
    },
  },
  window = {
    config = {
      border = "rounded",
      height = 20,
      width = 80,
      row = 5,
      col = 0,
    },
    preview = {
      border = "rounded",
      height = 15,
      width = 60,
    },
  },
})

-- Keymaps for Mini Pick
vim.keymap.set("n", "<leader>f", function()
  MiniPick.builtin.files()
end, { desc = "Find files" })
vim.keymap.set("n", "<leader>g", function()
  MiniPick.builtin.grep()
end, { desc = "Grep search" })
vim.keymap.set("n", "<leader>b", function()
  MiniPick.builtin.buffers()
end, { desc = "Find buffers" })
vim.keymap.set("n", "<leader>h", function()
  MiniPick.builtin.help()
end, { desc = "Find help" })
vim.keymap.set("n", "<leader>m", function()
  MiniPick.builtin.marks()
end, { desc = "Find marks" })
vim.keymap.set("n", "<leader>j", function()
  MiniPick.builtin.jumps()
end, { desc = "Find jumps" })
vim.keymap.set("n", "<leader>r", function()
  MiniPick.builtin.resume()
end, { desc = "Resume last pick" })

-- =============================================================================
-- Mini Sessions - Session management
-- =============================================================================
require("mini.sessions").setup({
  autosave = {
    current = false,
    enabled = true,
    trigger = { "BufWritePost", "TabClosed", "VimLeavePre" },
  },
  autoread = false,
  autowrite = true,
  cwd_behavior = "session",
  file = "Session.vim",
  force = {
    read = false,
    write = false,
    delete = false,
  },
  hooks = {
    pre = {
      read = nil,
      write = nil,
      delete = nil,
    },
    post = {
      read = nil,
      write = nil,
      delete = nil,
    },
  },
  mappings = {
    delete = "d",
    force = "f",
    open = "o",
    save = "s",
    select = "S",
  },
  path = vim.fn.stdpath("state") .. "/sessions",
})

-- Session keymaps
vim.keymap.set("n", "<leader>ss", function()
  MiniSessions.write()
end, { desc = "Save session" })
vim.keymap.set("n", "<leader>sl", function()
  MiniSessions.select("read")
end, { desc = "Load session" })
vim.keymap.set("n", "<leader>sd", function()
  MiniSessions.select("delete")
end, { desc = "Delete session" })

-- =============================================================================
-- Mini Notify - Notifications
-- =============================================================================
MiniNotify = require("mini.notify")
MiniNotify.setup({
  window = {
    config = {
      anchor = "SW",
      border = "rounded",
      col = 0,
      height = 10,
      row = 0,
      width = 60,
    },
  },
})

-- Set as default notification handler
vim.notify = MiniNotify.log

-- =============================================================================
-- Mini Clue - Show next key clues
-- =============================================================================
require("mini.clue").setup({
  triggers = {
    -- Leader triggers
    { mode = "n", keys = "<Leader>" },
    { mode = "x", keys = "<Leader>" },
    { mode = "n", keys = "\\" },
    { mode = "x", keys = "\\" },

    -- Built-in triggers
    { mode = "n", keys = "g" },
    { mode = "x", keys = "g" },
    { mode = "n", keys = "[" },
    { mode = "n", keys = "]" },
    { mode = "n", keys = "z" },
    { mode = "x", keys = "z" },
    { mode = "n", keys = "<C-w>" },
    { mode = "n", keys = "c" },
    { mode = "n", keys = "y" },
    { mode = "n", keys = "d" },
    { mode = "x", keys = "d" },
  },
  clues = {
    require("mini.clue").gen_clues.builtin_completion(),
    require("mini.clue").gen_clues.g(),
    require("mini.clue").gen_clues.z(),
  },
  window = {
    config = {
      anchor = "SW",
      border = "rounded",
      col = 0,
      height = 10,
      row = 0,
      width = 60,
    },
  },
})

-- =============================================================================
-- Mini Bufremove - Buffer removal
-- =============================================================================
require("mini.bufremove").setup()

-- =============================================================================
-- Mini Visits - Track and reuse file visits
-- =============================================================================
require("mini.visits").setup({
  options = {
    max_items = 10000,
    pattern = ".",
  },
})
