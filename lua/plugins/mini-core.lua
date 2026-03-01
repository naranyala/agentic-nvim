-- =============================================================================
-- Mini.nvim Core Modules Configuration
-- =============================================================================
-- Essential mini.nvim modules for text editing
-- =============================================================================

-- =============================================================================
-- Load and setup mini.nvim modules
-- =============================================================================

-- Mini Icons
MiniIcons = require("mini.icons")
MiniIcons.setup()

-- Mini Indentscope
MiniIndentscope = require("mini.indentscope")
MiniIndentscope.setup({
  draw = {
    delay = 0,
    animation = MiniIndentscope.gen_animation.none(),
  },
  options = {
    border = "top",
    indent_at_cursor = true,
    try_as_border = true,
  },
  symbol = "│",
})

-- Mini AI
MiniAi = require("mini.ai")
MiniAi.setup({
  custom_textobjects = {
    o = MiniAi.gen_spec.treesitter({
      a = { "@block.outer", "@conditional.outer", "@loop.outer" },
      i = { "@block.inner", "@conditional.inner", "@loop.inner" },
    }, {}),
    f = MiniAi.gen_spec.treesitter({
      a = { "@function.outer" },
      i = { "@function.inner" },
    }, {}),
    c = MiniAi.gen_spec.treesitter({
      a = { "@class.outer" },
      i = { "@class.inner" },
    }, {}),
  },
  n_lines = 500,
  search_method = "cover_or_next",
  silent = true,
})

-- Mini Comment
MiniComment = require("mini.comment")
MiniComment.setup({
  options = {
    custom_commentstring = nil,
    ignore_blank_lines = true,
    ignore_move = false,
    pre_hook = nil,
  },
})

-- Mini Pairs
MiniPairs = require("mini.pairs")
MiniPairs.setup({
  modes = { insert = true, command = true, terminal = false },
  skip_next = [=[[%w%%%'%[%"%.%`%$]]=],
  skip_ts = { "string" },
  skip_unbalanced = true,
  pairs = {
    { open = "(", close = ")" },
    { open = "[", close = "]" },
    { open = "{", close = "}" },
    { open = '"', close = '"' },
    { open = "'", close = "'" },
    { open = "`", close = "`" },
  },
})

-- Mini Surround
MiniSurround = require("mini.surround")
MiniSurround.setup({
  mappings = {
    add = "gsa",
    delete = "gsd",
    find = "gsf",
    find_left = "gsF",
    highlight = "gsh",
    replace = "gsr",
    update_n_lines = "gsn",
  },
  n_lines = 400,
  silent = true,
  special_lines = {
    ["("] = { "(", ")" },
    [")"] = { "(", ")" },
    ["["] = { "[", "]" },
    ["]"] = { "[", "]" },
    ["{"] = { "{", "}" },
    ["}"] = { "{", "}" },
    ["<"] = { "<", ">" },
    [">"] = { "<", ">" },
    ['"'] = { '"', '"' },
    ["'"] = { "'", "'" },
    ["`"] = { "`", "`" },
  },
})

-- Mini Operators
MiniOperators = require("mini.operators")
MiniOperators.setup({
  evaluate = {
    prefix = "ge",
    register = nil,
    silent = false,
  },
  exchange = {
    mapping_prefix = "gx",
    highlight = "IncSearch",
    recompute_highlight_delay = 0,
  },
  multiply = {
    prefix = "gm",
    register = nil,
  },
  replace = {
    prefix = "gr",
    register = nil,
  },
})

-- Mini Move
MiniMove = require("mini.move")
MiniMove.setup({
  mappings = {
    left = "<",
    right = ">",
    down = "J",
    up = "K",
    line_left = "<",
    line_right = ">",
    line_down = "J",
    line_up = "K",
  },
  options = {
    reindent = true,
  },
})

-- Mini Align
MiniAlign = require("mini.align")
MiniAlign.setup({
  mappings = {
    start = "ga",
    start_with_preview = "gA",
  },
})

-- Mini Splitjoin
MiniSplitjoin = require("mini.splitjoin")
MiniSplitjoin.setup({
  mappings = {
    toggle = "gj",
  },
  options = {
    align = true,
    indent_string = "  ",
  },
})

-- Mini Jump
MiniJump = require("mini.jump")
MiniJump.setup({
  delay = { [1] = 0, highlight = 0 },
  highlight = { group = "Search", timeout = 0 },
})

-- Mini Bracketed
MiniBracketed = require("mini.bracketed")
MiniBracketed.setup({
  buffer = { suffix = "b" },
  comment = { suffix = "c" },
  conflict = { suffix = "x" },
  diagnostic = { suffix = "d" },
  file = { suffix = "f" },
  indent = { suffix = "i" },
  jump = { suffix = "j" },
  oldfile = { suffix = "o" },
  scope = { suffix = "s" },
  treesitter = { suffix = "t" },
  undo = { suffix = "u" },
  window = { suffix = "w" },
  yank = { suffix = "y" },
})

-- Mini Trailspace
MiniTrailspace = require("mini.trailspace")
MiniTrailspace.setup({
  delay = 0,
  highlight = "MiniTrailspace",
  only_in_normal_buffers = true,
})

-- Mini Cursorword
MiniCursorword = require("mini.cursorword")
MiniCursorword.setup({
  delay = 150,
})
