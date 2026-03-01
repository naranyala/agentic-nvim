-- =============================================================================
-- Web Development Profile
-- =============================================================================
-- JavaScript, TypeScript, HTML, CSS, JSON development with LSP support
-- =============================================================================

-- Load core options and keymaps
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- =============================================================================
-- Setup mini.deps with web development plugins
-- =============================================================================
MiniDeps = require("mini.deps")

MiniDeps.setup({
  packages = {
    -- Core mini.nvim library
    {
      source = "echasnovski/mini.nvim",
      branch = "stable",
    },

    -- Treesitter for web languages
    {
      source = "nvim-treesitter/nvim-treesitter",
      depends = {
        "nvim-treesitter/nvim-treesitter-textobjects",
      },
    },

    -- LSP for web languages
    {
      source = "neovim/nvim-lspconfig",
      depends = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
      },
    },

    -- Completion
    {
      source = "hrsh7th/nvim-cmp",
      depends = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "rafamadriz/friendly-snippets",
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

    -- Tailwind CSS support (optional)
    {
      source = "neovim/nvim-lspconfig",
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

-- =============================================================================
-- Treesitter Configuration for Web Languages
-- =============================================================================
require("nvim-treesitter.configs").setup({
  ensure_installed = {
    "javascript",
    "typescript",
    "tsx",
    "html",
    "css",
    "scss",
    "json",
    "jsonc",
    "json5",
    "yaml",
    "markdown",
    "markdown_inline",
    "bash",
    "lua",
    "vim",
    "vimdoc",
    "query",
    "diff",
    "git_config",
    "gitcommit",
    "gitignore",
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
-- LSP Configuration for Web Languages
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

local capabilities = require("cmp_nvim_lsp").default_capabilities(vim.lsp.protocol.make_client_capabilities())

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
    "tsserver",         -- TypeScript/JavaScript
    "cssls",            -- CSS
    "html",             -- HTML
    "jsonls",           -- JSON
    "yamlls",           -- YAML
    "tailwindcss",      -- Tailwind CSS
    "eslint",           -- ESLint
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
require("lspconfig").tsserver.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  init_options = {
    preferences = {
      disableSuggestions = false,
      quotePreference = "double",
      includeCompletionsForModuleExports = true,
      includeCompletionsWithInsertText = true,
      includeCompletionsWithSnippetText = true,
      includeAutomaticOptionalChainCompletions = true,
      includeCompletionsWithClassMemberSnippets = true,
      includeCompletionsWithObjectLiteralMethodSnippets = true,
      useLabelDetailsInCompletionEntries = true,
      allowIncompleteCompletions = true,
      allowRenameOfImportPath = true,
      providePrefixAndSuffixTextForRename = true,
      provideRefactorNotApplicableReason = true,
      allowTextChangesInNewFiles = true,
      lazyConfigFilePath = "",
      enable = true,
    },
  },
})

require("lspconfig").cssls.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  init_options = {
    provideFormatter = true,
  },
})

require("lspconfig").html.setup({
  capabilities = capabilities,
  on_attach = on_attach,
})

require("lspconfig").jsonls.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    json = {
      schemas = require("schemastore").json.schemas(),
      validate = { enable = true },
    },
  },
})

require("lspconfig").yamlls.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  settings = {
    yaml = {
      schemas = require("schemastore").yaml.schemas(),
      schemaStore = {
        enable = true,
        url = "https://www.schemastore.org/api/json/catalog.json",
      },
    },
  },
})

require("lspconfig").tailwindcss.setup({
  capabilities = capabilities,
  on_attach = on_attach,
  filetypes = {
    "html",
    "css",
    "scss",
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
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
-- nvim-cmp Configuration
-- =============================================================================
local cmp = require("cmp")
local luasnip = require("luasnip")

-- Load snippets
require("luasnip.loaders.from_vscode").lazy_load()

cmp.setup({
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  completion = {
    completeopt = "menu,menuone,noinsert",
    keyword_length = 1,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-n>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
    ["<C-p>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert }),
    ["<C-d>"] = cmp.mapping.scroll_docs(-4),
    ["<C-f>"] = cmp.mapping.scroll_docs(4),
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<C-e>"] = cmp.mapping.abort(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "luasnip" },
    { name = "path" },
  }, {
    { name = "buffer" },
  }),
  formatting = {
    format = function(entry, vim_item)
      vim_item.menu = ({
        nvim_lsp = "[LSP]",
        luasnip = "[Snippet]",
        buffer = "[Buffer]",
        path = "[Path]",
      })[entry.source.name]
      return vim_item
    end,
  },
  window = {
    completion = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  },
  experimental = {
    ghost_text = true,
  },
})

-- Cmdline completion
cmp.setup.cmdline({ "/", "?" }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = {
    { name = "buffer" },
  },
})

cmp.setup.cmdline(":", {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = "path" },
  }, {
    { name = "cmdline" },
  }),
})

-- LuaSnip setup
require("luasnip").setup({
  history = true,
  delete_check_events = "TextChanged",
  region_check_events = "CursorMoved",
})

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
