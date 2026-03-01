-- =============================================================================
-- Mini.nvim Appearance Modules Configuration
-- =============================================================================
-- Colorschemes, statusline, tabline, and visual enhancements
-- =============================================================================

-- =============================================================================
-- Mini Hues - Generate colorschemes
-- =============================================================================
vim.cmd.colorscheme("minicyan")

-- =============================================================================
-- Mini Statusline - Status line
-- =============================================================================
MiniStatusline = require("mini.statusline")
MiniStatusline.setup({
  content = {
    active = function()
      local mode, mode_hl = MiniStatusline.section_mode({ trunc_width = 120 })
      local git = MiniStatusline.section_git({ trunc_width = 75 })
      local diagnostics = MiniStatusline.section_diagnostics({ trunc_width = 75 })
      local filename = MiniStatusline.section_filename({ trunc_width = 140 })
      local fileinfo = MiniStatusline.section_fileinfo({ trunc_width = 120 })
      local location = MiniStatusline.section_location({ trunc_width = 75 })
      return MiniStatusline.combine_groups({
        { hl = "MiniStatuslineMode", left = mode, right = mode_hl },
        { hl = "MiniStatuslineFilename", left = filename },
        "%<",
        { hl = "MiniStatuslineFileinfo", right = fileinfo },
        { hl = "MiniStatuslineGit", right = git },
        { hl = "MiniStatuslineDiagnostics", right = diagnostics },
        { hl = "MiniStatuslineLocation", right = location },
      })
    end,
    inactive = function()
      local filename = MiniStatusline.section_filename({ trunc_width = 140 })
      return MiniStatusline.combine_groups({
        { hl = "MiniStatuslineFilename", left = filename },
      })
    end,
  },
  use_icons = true,
  show_icons = true,
})

-- =============================================================================
-- Mini Tabline - Tab line
-- =============================================================================
MiniTabline = require("mini.tabline")
MiniTabline.setup({
  show_icons = true,
})

-- =============================================================================
-- Mini Animate - Animations for common actions
-- =============================================================================
MiniAnimate = require("mini.animate")
MiniAnimate.setup({
  cursor = { enable = false },
  open = {
    enable = true,
    timing = MiniAnimate.gen_timing.linear({ duration = 100, unit = "total" }),
  },
  close = {
    enable = true,
    timing = MiniAnimate.gen_timing.linear({ duration = 100, unit = "total" }),
  },
  resize = {
    enable = true,
    timing = MiniAnimate.gen_timing.linear({ duration = 150, unit = "total" }),
  },
  scroll = {
    enable = true,
    timing = MiniAnimate.gen_timing.linear({ duration = 100, unit = "total" }),
  },
})

-- =============================================================================
-- Mini Hipatterns - Highlight patterns in text
-- =============================================================================
MiniHipatterns = require("mini.hipatterns")
MiniHipatterns.setup({
  highlighters = {
    hex_color = MiniHipatterns.gen_highlighter.hex_color(),
    fixme = {
      pattern = "%f[%w]()FIXME()%f[%W]",
      group = "MiniHipatternsFixme",
    },
    hack = {
      pattern = "%f[%w]()HACK()%f[%W]",
      group = "MiniHipatternsHack",
    },
    todo = {
      pattern = "%f[%w]()TODO()%f[%W]",
      group = "MiniHipatternsTodo",
    },
    note = {
      pattern = "%f[%w]()NOTE()%f[%W]",
      group = "MiniHipatternsNote",
    },
  },
})

-- =============================================================================
-- Mini Map - Buffer overview
-- =============================================================================
MiniMap = require("mini.map")
MiniMap.setup({
  symbols = {
    encode = MiniMap.gen_encode_symbols.dot("3x2"),
    scroll_line = "█",
    scroll_view = "┃",
  },
  window = {
    border = "none",
    focusable = false,
    side = "right",
    width = 20,
    winblend = 50,
  },
  integrate = {
    diff = { enabled = true },
    diagnostics = { enabled = true },
    search = { enabled = true },
  },
  show_integration = {
    diff = true,
    diagnostics = true,
    search = true,
  },
})

vim.keymap.set("n", "<leader>mm", function()
  MiniMap.toggle()
end, { desc = "Toggle mini map" })

-- =============================================================================
-- Mini Diff - Git diff hunks
-- =============================================================================
MiniDiff = require("mini.diff")
MiniDiff.setup({
  view = {
    style = "sign",
    signs = {
      add = "▎",
      change = "▎",
      delete = "▁",
    },
  },
})

vim.keymap.set("n", "]g", function()
  MiniDiff["goto"]({ forward = true })
end, { desc = "Next git hunk" })
vim.keymap.set("n", "[g", function()
  MiniDiff["goto"]({ forward = false })
end, { desc = "Previous git hunk" })
vim.keymap.set("n", "<leader>gd", function()
  MiniDiff.toggle_overlay()
end, { desc = "Toggle diff overlay" })
