-- =============================================================================
-- System Programming Profile
-- =============================================================================
-- C, C++, Rust, Go, Lua development with LSP support
-- =============================================================================

-- Load core options and keymaps
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- =============================================================================
-- Setup mini.deps with system programming plugins
-- =============================================================================
MiniDeps = require("mini.deps")

MiniDeps.setup({
  packages = {
    -- Core mini.nvim library
    {
      source = "echasnovski/mini.nvim",
      branch = "stable",
    },

    -- Treesitter for C, C++, Rust, Go, Lua
    {
      source = "nvim-treesitter/nvim-treesitter",
      depends = {
        "nvim-treesitter/nvim-treesitter-textobjects",
      },
    },

    -- LSP for system languages
    {
      source = "neovim/nvim-lspconfig",
      depends = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
      },
    },

    -- Git integration
    {
      source = "lewis6991/gitsigns.nvim",
    },

    -- Which-key for keybinding hints
    {
      source = "folke/which-key.nvim",
    },

    -- Local profile picker
    {
      source = "local/profile-picker",
    },
  },
})

-- =============================================================================
-- Load plugin configurations
-- =============================================================================
require("plugins.mini-core")
require("plugins.mini-workflow")
require("plugins.mini-appearance")

-- Load Treesitter with system languages
require("nvim-treesitter.configs").setup({
  ensure_installed = {
    "c",
    "cpp",
    "rust",
    "go",
    "gomod",
    "gosum",
    "gowork",
    "lua",
    "luadoc",
    "bash",
    "make",
    "vim",
    "vimdoc",
    "query",
    "diff",
    "git_config",
    "gitcommit",
    "gitignore",
    "git_rebase",
    "gitattributes",
  },
  auto_install = true,
  highlight = {
    enable = true,
    additional_vim_regex_highlighting = false,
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

-- Treesitter textobjects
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
    },
  },
  move = {
    enable = true,
    set_jumps = true,
    goto_next_start = {
      ["]f"] = "@function.outer",
      ["]c"] = "@class.outer",
      ["]a"] = "@parameter.inner",
    },
    goto_previous_start = {
      ["[f"] = "@function.outer",
      ["[c"] = "@class.outer",
      ["[a"] = "@parameter.inner",
    },
  },
})

-- =============================================================================
-- LSP Configuration for System Languages
-- =============================================================================
local border = {
  { "┌", "FloatBorder" },
  { "─", "FloatBorder" },
  { "┐", "FloatBorder" },
  { "│", "FloatBorder" },
  { "┘", "FloatBorder" },
  { "─", "FloatBorder" },
  { "└", "FloatBorder" },
  { "│", "FloatBorder" },
}

local on_attach = function(client, bufnr)
  local map = function(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
  end

  -- Navigation
  map("n", "gd", vim.lsp.buf.definition, "Go to definition")
  map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
  map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
  map("n", "gr", vim.lsp.buf.references, "Go to references")
  map("n", "gt", vim.lsp.buf.type_definition, "Go to type definition")

  -- Diagnostics
  map("n", "[d", vim.diagnostic.goto_prev, "Previous diagnostic")
  map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")

  -- LSP actions
  map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
  map("n", "<leader>cr", vim.lsp.buf.rename, "Rename")
  map("n", "<leader>cf", function()
    vim.lsp.buf.format({ async = true })
  end, "Format buffer")

  -- Hover and signature
  map("n", "K", vim.lsp.buf.hover, "Hover")
  map("n", "<C-k>", vim.lsp.buf.signature_help, "Signature help")
end

local capabilities = vim.lsp.protocol.make_client_capabilities()

-- Mason setup
require("mason").setup({
  ui = {
    border = "rounded",
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "✗",
    },
  },
})

require("mason-lspconfig").setup({
  ensure_installed = {
    "clangd",           -- C/C++
    "rust_analyzer",    -- Rust
    "gopls",            -- Go
    "lua_ls",           -- Lua
    "bashls",           -- Bash
  },
  handlers = {
    function(server_name)
      require("lspconfig")[server_name].setup({
        capabilities = capabilities,
        on_attach = on_attach,
      })
    end,
  },
})

-- Configure specific servers
require("lspconfig").clangd.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
  },
})

require("lspconfig").rust_analyzer.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    ["rust-analyzer"] = {
      cargo = {
        allFeatures = true,
      },
      checkOnSave = {
        allFeatures = true,
        command = "clippy",
      },
    },
  },
})

require("lspconfig").gopls.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    gopls = {
      gofumpt = true,
      staticcheck = true,
      usePlaceholders = true,
      completeUnimported = true,
    },
  },
})

require("lspconfig").lua_ls.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = {
        checkThirdParty = false,
        library = vim.api.nvim_get_runtime_file("", true),
      },
      completion = {
        callSnippet = "Replace",
      },
      telemetry = {
        enable = false,
      },
    },
  },
})

-- Diagnostic configuration
vim.diagnostic.config({
  virtual_text = {
    prefix = "●",
    source = "if_many",
  },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = border,
    source = "always",
  },
})

vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, { border = border })
vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(vim.lsp.handlers.signature_help, { border = border })

-- =============================================================================
-- Git Signs
-- =============================================================================
require("gitsigns").setup({
  signs = {
    add = { text = "│" },
    change = { text = "│" },
    delete = { text = "_" },
  },
  signcolumn = true,
  numhl = false,
  linehl = false,
})

-- =============================================================================
-- Which-key
-- =============================================================================
require("which-key").setup({
  win = {
    border = "rounded",
    padding = { 2, 2, 2, 2 },
  },
  show_help = true,
  show_keys = true,
})

local wk = require("which-key")
wk.add({
  { "<leader>b", group = "Buffer" },
  { "<leader>c", group = "Code" },
  { "<leader>f", group = "File/Search" },
  { "<leader>g", group = "Git" },
  { "<leader>p", group = "Profile" },
  { "<leader>s", group = "Session" },
  { "<leader>u", group = "UI Toggle" },
  { "<leader>w", group = "Window/Write" },
  { "gs", group = "Surround" },
  { "g", group = "Go/Global" },
})

-- =============================================================================
-- Load local plugins
-- =============================================================================
require("plugins.local.profile-picker").setup()

-- Set colorscheme
vim.cmd.colorscheme("minicyan")
