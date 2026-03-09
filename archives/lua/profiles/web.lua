-- =============================================================================
-- Web Development Profile (TypeScript/Angular Focus)
-- =============================================================================
-- Using tpope's legendary plugins instead of mini.nvim
-- =============================================================================

return {
  -- =============================================================================
  -- tpope's vim-surround (replaces mini.surround)
  -- =============================================================================
  {
    "tpope/vim-surround",
    lazy = false,
  },

  -- =============================================================================
  -- tpope's vim-commentary (replaces mini.comment)
  -- =============================================================================
  {
    "tpope/vim-commentary",
    lazy = false,
  },

  -- =============================================================================
  -- tpope's vim-unimpaired (replaces mini.bracketed)
  -- =============================================================================
  {
    "tpope/vim-unimpaired",
    lazy = false,
  },

  -- =============================================================================
  -- tpope's vim-repeat (enhance repeat functionality)
  -- =============================================================================
  {
    "tpope/vim-repeat",
    lazy = false,
  },

  -- =============================================================================
  -- tpope's vim-speeddating (date manipulation)
  -- =============================================================================
  {
    "tpope/vim-speeddating",
    lazy = false,
  },

  -- =============================================================================
  -- tpope's vim-ragtag (HTML/XML mappings)
  -- =============================================================================
  {
    "tpope/vim-ragtag",
    ft = { "html", "xml", "htmldjango", "htmleex" },
  },

  -- =============================================================================
  -- tpope's vim-endwise (smart end insertion)
  -- =============================================================================
  {
    "tpope/vim-endwise",
    lazy = false,
  },

  -- =============================================================================
  -- tpope's vim-abolish (spelling corrections)
  -- =============================================================================
  {
    "tpope/vim-abolish",
    lazy = false,
  },

  -- =============================================================================
  -- tpope's vim-fugitive (Git integration)
  -- =============================================================================
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "G", "Gdiff", "Gblame", "Glog", "Gstatus" },
  },

  -- =============================================================================
  -- tpope's vim-rhubarb (GitHub integration for fugitive)
  -- =============================================================================
  {
    "tpope/vim-rhubarb",
    dependencies = { "tpope/vim-fugitive" },
    cmd = { "Gbrowse" },
  },

  -- =============================================================================
  -- Oil.nvim - File Explorer
  -- =============================================================================
  {
    "stevearc/oil.nvim",
    opts = {},
    keys = {
      { "<leader>e", "<cmd>Oil<CR>", desc = "Open file explorer" },
    },
  },

  -- =============================================================================
  -- Which-key
  -- =============================================================================
  {
    "folke/which-key.nvim",
    lazy = false,
    opts = {
      win = { border = "rounded", padding = { 2, 2, 2, 2 } },
      show_help = true,
      show_keys = true,
    },
  },

  -- =============================================================================
  -- Treesitter
  -- =============================================================================
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TSUpdate", "TSUpdateSync", "TSInstallInfo" },
    opts = {
      ensure_installed = {
        "typescript", "tsx", "javascript",
        "html", "css", "scss",
        "json", "jsonc", "json5",
        "yaml", "markdown", "markdown_inline",
        "bash", "lua", "vim", "vimdoc",
        "query", "diff", "git_config",
        "gitcommit", "gitignore",
      },
      auto_install = true,
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
        disable = function(lang, buf)
          local max_filesize = 100 * 1024
          local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
          if ok and stats and stats.size > max_filesize then
            return true
          end
        end,
      },
      indent = { enable = true },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<C-space>",
          node_incremental = "<C-space>",
          scope_incremental = false,
          node_decremental = "<bs>",
        },
      },
    },
  },

  -- =============================================================================
  -- Treesitter Textobjects
  -- =============================================================================
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    lazy = false,
    config = function()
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
    end,
  },

  -- =============================================================================
  -- Mason
  -- =============================================================================
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    build = ":MasonUpdate",
    opts = {
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },

  -- =============================================================================
  -- nvim-cmp (Autocompletion)
  -- =============================================================================
  {
    "hrsh7th/nvim-cmp",
    lazy = false,
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "rafamadriz/friendly-snippets",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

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
      })

      cmp.setup.cmdline({ "/", "?" }, {
        mapping = cmp.mapping.preset.cmdline(),
        sources = { { name = "buffer" } },
      })

      cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
      })

      require("luasnip").setup({
        history = true,
        delete_check_events = "TextChanged",
        region_check_events = "CursorMoved",
      })
    end,
  },

  -- =============================================================================
  -- Git Signs
  -- =============================================================================
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "│" },
        change = { text = "│" },
        delete = { text = "_" },
      },
      signcolumn = true,
      numhl = false,
      linehl = false,
    },
  },

  -- =============================================================================
  -- Trouble.nvim
  -- =============================================================================
  {
    "folke/trouble.nvim",
    cmd = { "Trouble" },
    opts = {
      mode = "diagnostics",
      auto_close = true,
    },
    keys = {
      { "<leader>tt", "<cmd>Trouble toggle<CR>", desc = "Toggle trouble" },
      { "<leader>tw", "<cmd>Trouble toggle workspace_diagnostics<CR>", desc = "Workspace diagnostics" },
    },
  },

  -- =============================================================================
  -- Package Info
  -- =============================================================================
  {
    "vuki656/package-info.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    lazy = false,
    opts = {
      icons = {
        enable = true,
        style = {
          up_to_date = "|  ",
          outdated = "|  ",
        },
      },
    },
  },

  -- =============================================================================
  -- Colorizer
  -- =============================================================================
  {
    "NvChad/nvim-colorizer.lua",
    lazy = false,
    opts = {
      filetypes = {
        "css", "scss", "javascript", "typescript",
        "html", "javascriptreact", "typescriptreact",
      },
      user_default_options = {
        RGB = true,
        RRGGBB = true,
        names = true,
        RRGGBBAA = true,
        rgb_fn = true,
        hsl_fn = true,
        css = true,
        css_fn = true,
        mode = "virtualtext",
        tailwind = true,
        always_update = true,
      },
    },
  },
}
