-- =============================================================================
-- Treesitter Configuration
-- =============================================================================
-- Syntax highlighting, indentation, and code navigation
-- =============================================================================

-- =============================================================================
-- NVIM Treesitter
-- =============================================================================
require("nvim-treesitter.configs").setup({
  ensure_installed = {
    "bash",
    "c",
    "css",
    "diff",
    "git_config",
    "git_rebase",
    "gitattributes",
    "gitcommit",
    "gitignore",
    "go",
    "gomod",
    "gosum",
    "gowork",
    "graphql",
    "html",
    "http",
    "javascript",
    "jsdoc",
    "json",
    "json5",
    "jsonc",
    "lua",
    "luadoc",
    "luap",
    "make",
    "markdown",
    "markdown_inline",
    "perl",
    "php",
    "phpdoc",
    "python",
    "query",
    "regex",
    "rust",
    "sql",
    "toml",
    "tsx",
    "typescript",
    "vim",
    "vimdoc",
    "xml",
    "yaml",
  },
  auto_install = true,
  highlight = {
    enable = true,
    additional_vim_regex_highlighting = false,
    disable = function(lang, buf)
      local max_filesize = 100 * 1024 -- 100 KB
      local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
      if ok and stats and stats.size > max_filesize then
        return true
      end
    end,
  },
  indent = {
    enable = true,
  },
  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = "<C-space>",
      node_incremental = "<C-space>",
      scope_incremental = false,
      node_decremental = "<bs>",
    },
  },
})

-- =============================================================================
-- Treesitter Textobjects
-- =============================================================================
require("nvim-treesitter-textobjects").setup({
  select = {
    enable = true,
    lookahead = true,
    keymaps = {
      ["aa"] = "@parameter.outer",
      ["ia"] = "@parameter.inner",
      ["af"] = "@function.outer",
      ["if"] = "@function.inner",
      ["ac"] = "@class.outer",
      ["ic"] = "@class.inner",
      ["il"] = "@loop.inner",
      ["al"] = "@loop.outer",
      ["ai"] = "@conditional.outer",
      ["ii"] = "@conditional.inner",
    },
  },
  move = {
    enable = true,
    set_jumps = true,
    goto_next_start = {
      ["]f"] = "@function.outer",
      ["]c"] = "@class.outer",
      ["]a"] = "@parameter.inner",
      ["]l"] = "@loop.inner",
      ["]i"] = "@conditional.inner",
    },
    goto_next_end = {
      ["]F"] = "@function.outer",
      ["]C"] = "@class.outer",
      ["]A"] = "@parameter.inner",
      ["]L"] = "@loop.inner",
      ["]I"] = "@conditional.inner",
    },
    goto_previous_start = {
      ["[f"] = "@function.outer",
      ["[c"] = "@class.outer",
      ["[a"] = "@parameter.inner",
      ["[l"] = "@loop.inner",
      ["[i"] = "@conditional.inner",
    },
    goto_previous_end = {
      ["[F"] = "@function.outer",
      ["[C"] = "@class.outer",
      ["[A"] = "@parameter.inner",
      ["[L"] = "@loop.inner",
      ["[I"] = "@conditional.inner",
    },
  },
  swap = {
    enable = true,
    swap_next = {
      ["<leader>sa"] = "@parameter.inner",
      ["<leader>sf"] = "@function.outer",
      ["<leader>sc"] = "@class.outer",
    },
    swap_previous = {
      ["<leader>sA"] = "@parameter.inner",
      ["<leader>sF"] = "@function.outer",
      ["<leader>sC"] = "@class.outer",
    },
  },
})

-- =============================================================================
-- Treesitter Context Commentstring
-- =============================================================================
require("ts_context_commentstring").setup({
  enable_autocmd = false,
  enable = true,
})

-- =============================================================================
-- Rainbow Delimiters (Treesitter-based)
-- =============================================================================
local rainbow = require("rainbow-delimiters")
vim.g.rainbow_delimiters = {
  strategy = {
    [""] = rainbow.strategy["global"],
    vim = rainbow.strategy["local"],
  },
  query = {
    [""] = "rainbow-delimiters",
    lua = "rainbow-blocks",
  },
  priority = {
    [""] = 110,
    lua = 210,
  },
  highlight = {
    "RainbowDelimiterRed",
    "RainbowDelimiterYellow",
    "RainbowDelimiterBlue",
    "RainbowDelimiterOrange",
    "RainbowDelimiterGreen",
    "RainbowDelimiterViolet",
    "RainbowDelimiterCyan",
  },
}
require("rainbow-delimiters.setup").setup()
