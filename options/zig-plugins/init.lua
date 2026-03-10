-- =============================================================================
-- Zig Plugins - First-class Native Plugins
-- =============================================================================
--
-- Zig plugins are first-class citizens. These are native implementations
-- written in Zig that interact with Neovim via msgpack-rpc API or CLI.
--
-- Each module provides plugin specs that use the CLI tools in cli/src/
-- If a zig plugin is not available, the system falls back to lua plugins.

local M = {}

local function has_cli(name)
  return vim.fn.executable("nvim-" .. name) == 1
end

local function get_cli_path(name)
  local base = vim.fn.stdpath("data") .. "/bin"
  return base .. "/nvim-" .. name
end

M.telescope = function(opts)
  opts = opts or {}
  local use_cli = has_cli("fuzzy")

  if use_cli then
    return {
      "nvim-telescope/telescope.nvim",
      dependencies = { "nvim-lua/plenary.nvim" },
      keys = {
        { "<leader>ff", function()
          local input = vim.fn.input("Find Files: ")
          if #input > 0 then
            vim.fn.jobstart({ "nvim-pick" }, {
              on_stdout = function(_, data)
                if data and #data > 0 then
                  vim.cmd("edit " .. data[1])
                end
              end,
            })
          end
        end, desc = "Find files" },
        { "<leader>fg", function()
          local input = vim.fn.input("Live Grep: ")
          if #input > 0 then
            vim.fn.jobstart({ "nvim-grep", input }, {
              on_stdout = function(_, data)
                if data and #data > 0 then
                  vim.cmd("copen")
                  vim.fn.setqflist({}, "r", { items = data })
                end
              end,
            })
          end
        end, desc = "Live grep" },
      },
      config = function()
        local telescope = require("telescope")
        telescope.setup({
          defaults = {
            file_ignore_patterns = opts.ignore_patterns or { "node_modules", ".git", "dist", "build" },
          },
        })
      end,
    }
  else
    return {
      "nvim-telescope/telescope.nvim",
      dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope-fzf-native.nvim" },
      build = "make",
      keys = {
        { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
        { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
        { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
        opts.recent and { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" } or nil,
      },
      config = function()
        require("telescope").load_extension("fzf")
      end,
    }
  end
end

M.lsp = function(opts)
  opts = opts or {}
  local servers = opts.servers or { "lua_ls" }
  local cmp_enabled = opts.cmp ~= false

  local deps = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  }

  if cmp_enabled then
    vim.list_extend(deps, {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/nvim-cmp",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    })
  end

  if opts.lspkind then
    table.insert(deps, "onsails/lspkind.nvim")
  end

  return {
    "neovim/nvim-lspconfig",
    dependencies = deps,
    config = function()
      if cmp_enabled then
        local cmp = require("cmp")
        local format = nil
        if opts.lspkind then
          format = { format = require("lspkind").cmp_format() }
        end

        cmp.setup(vim.tbl_extend("force", {
          mapping = cmp.mapping.preset.insert({
            ["<C-b>"] = cmp.mapping.scroll_docs(-4),
            ["<C-f>"] = cmp.mapping.scroll_docs(4),
            ["<C-Space>"] = cmp.mapping.complete(),
            ["<C-e>"] = cmp.mapping.abort(),
            ["<CR>"] = cmp.mapping.confirm({ select = true }),
          }),
          sources = cmp.config.sources(
            { { name = "nvim_lsp" }, { name = "luasnip" } },
            { { name = "buffer" }, { name = "path" } }
          ),
        }, format or {}))
      end

      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      require("mason").setup()
      require("mason-lspconfig").setup({ ensure_installed = servers })

      local lspconfig = require("lspconfig")
      for _, server in ipairs(servers) do
        lspconfig[server].setup({ capabilities = capabilities })
      end

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local buf = args.buf
          local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc })
          end
          map("n", "gd", vim.lsp.buf.definition, "Go to definition")
          map("n", "gr", vim.lsp.buf.references, "References")
          map("n", "K", vim.lsp.buf.hover, "Hover")
          map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("n", "<leader>rn", vim.lsp.buf.rename, "Rename")
          map("n", "[d", vim.diagnostic.goto_prev, "Prev diagnostic")
          map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")
        end,
      })
    end,
  }
end

M.treesitter = function(opts)
  opts = opts or {}
  return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = opts.languages or { "lua", "vim", "vimdoc", "zig" },
        highlight = { enable = true },
        indent = opts.indent ~= false,
      })
    end,
  }
end

M.git = function(opts)
  opts = opts or {}
  local use_cli = has_cli("git")

  if use_cli then
    return {
      "lewis6991/gitsigns.nvim",
      config = function()
        require("gitsigns").setup({
          on_attach = function(bufnr)
            local gs = require("gitsigns")
            local function map(mode, lhs, rhs, desc)
              vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
            end
            map("n", "]h", gs.next_hunk, "Next hunk")
            map("n", "[h", gs.prev_hunk, "Prev hunk")
            map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
            map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
          end,
        })
      end,
    }
  else
    return {
      "lewis6991/gitsigns.nvim",
      config = function()
        require("gitsigns").setup()
      end,
    }
  end
end

M.lualine = function(opts)
  opts = opts or {}
  return {
    "nvim-lualine/lualine.nvim",
    config = function()
      local config = { options = { theme = opts.theme or "tokyonight" } }
      if opts.icons == false then
        config.options.icons_enabled = false
        config.options.component_separators = ""
        config.options.section_separators = ""
      end
      require("lualine").setup(config)
    end,
  }
end

M.bufferline = {
  "akinsho/bufferline.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("bufferline").setup({
      options = {
        mode = "buffers",
        diagnostics = "nvim_lsp",
        show_close_icon = true,
        show_buffer_close_icons = true,
      },
    })
  end,
}

M.colorscheme = {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("tokyonight")
  end,
}

M.which_key = {
  "folke/which-key.nvim",
  event = "VeryLazy",
  config = function()
    require("which-key").setup()
  end,
}

M.notify = {
  "rcarriga/nvim-notify",
  event = "VeryLazy",
  config = function()
    require("notify").setup({ default_title = "Neovim" })
  end,
}

M.autopairs = {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  config = function()
    require("nvim-autopairs").setup({})
  end,
}

M.comment = {
  "numToStr/Comment.nvim",
  keys = { { "gc", mode = { "n", "v" }, desc = "Toggle comment" } },
  config = function()
    require("Comment").setup()
  end,
}

M.surround = {
  "kylechui/nvim-surround",
  keys = {
    { "ys", mode = "n", desc = "Add surround" },
    { "ds", mode = "n", desc = "Delete surround" },
    { "cs", mode = "n", desc = "Change surround" },
  },
  config = function()
    require("nvim-surround").setup()
  end,
}

M.oil = {
  "stevearc/oil.nvim",
  keys = { { "<leader>e", "<cmd>Oil<cr>", desc = "Open oil" } },
  config = function()
    require("oil").setup({
      default_file_explorer = true,
      delete_to_trash = false,
      skip_confirm_for_simple_edits = true,
      view_options = {
        show_hidden = true,
        is_hidden_file = function(name)
          return name:match("^\\.") ~= nil
        end,
      },
    })
  end,
}

M.tpope = {
  { "tpope/vim-surround", lazy = false },
  { "tpope/vim-commentary", lazy = false, keys = { { "gc", mode = { "n", "v" } } } },
  { "tpope/vim-fugitive", cmd = { "Git", "Gdiff", "Gblame", "Glog", "Gstatus" } },
  { "tpope/vim-rsi", lazy = false },
  { "tpope/vim-unimpaired", lazy = false },
  { "tpope/vim-repeat", lazy = false },
}

M.cli_fuzzy = function(opts)
  opts = opts or {}
  return {
    dir = vim.fn.stdpath("data") .. "/site/pack/vendor/start/nvim-cli",
    cond = has_cli("fuzzy"),
  }
end

M.cli_grep = function(opts)
  opts = opts or {}
  return {
    cond = has_cli("grep"),
  }
end

M.cli_pick = function(opts)
  opts = opts or {}
  return {
    cond = has_cli("pick"),
  }
end

M.cli_fzf = function(opts)
  opts = opts or {}
  return {
    cond = has_cli("fzf"),
  }
end

M.cli_task = function(opts)
  opts = opts or {}
  return {
    cond = has_cli("task"),
  }
end

M.cli_buffer = function(opts)
  opts = opts or {}
  return {
    cond = has_cli("buffer"),
  }
end

M.cli_lsp = function(opts)
  opts = opts or {}
  return {
    cond = has_cli("lsp"),
  }
end

M.cli_bookmark = function(opts)
  opts = opts or {}
  return {
    cond = has_cli("bookmark"),
  }
end

M.bookmark = function(opts)
  opts = opts or {}
  local use_cli = has_cli("bookmark")

  if use_cli then
    return {
      "nvim-bookmarks",
      event = "VeryLazy",
      config = function()
        local bookmark = {}

        bookmark.add = function(description)
          description = description or ""
          local filepath = vim.fn.expand("%:p")
          local line = vim.fn.line(".")
          local cmd = string.format("nvim-bookmark add '%s' %d '%s'", filepath, line, description)
          vim.fn.system(cmd)
          vim.notify("Bookmark added at line " .. line, vim.log.levels.INFO)
        end

        bookmark.remove = function(id)
          id = id or vim.fn.input("Bookmark ID to remove: ")
          if id and id ~= "" then
            local cmd = string.format("nvim-bookmark remove %s", id)
            vim.fn.system(cmd)
            vim.notify("Bookmark removed", vim.log.levels.INFO)
          end
        end

        bookmark.list = function()
          local cmd = "nvim-bookmark list"
          local output = vim.fn.system(cmd)
          vim.cmd("echo '" .. output:gsub("'", "''") .. "'")
        end

        bookmark.search = function(query)
          query = query or vim.fn.input("Search bookmarks: ")
          if query and query ~= "" then
            local cmd = string.format("nvim-bookmark search '%s'", query)
            local output = vim.fn.system(cmd)
            vim.cmd("below split | enew")
            vim.api.nvim_putright(vim.split(output, "\n"), "l", true, true)
          end
        end

        vim.api.nvim_create_user_command("BookmarkAdd", function(opts)
          bookmark.add(opts.args)
        end, { nargs = "?", desc = "Add bookmark at current line" })

        vim.api.nvim_create_user_command("BookmarkRemove", function(opts)
          bookmark.remove(opts.args)
        end, { nargs = "?", desc = "Remove bookmark" })

        vim.api.nvim_create_user_command("BookmarkList", function()
          bookmark.list()
        end, { desc = "List all bookmarks" })

        vim.api.nvim_create_user_command("BookmarkSearch", function(opts)
          bookmark.search(opts.args)
        end, { nargs = "?", desc = "Search bookmarks" })

        vim.keymap.set("n", "ma", function() bookmark.add("") end, { desc = "Add bookmark" })
        vim.keymap.set("n", "md", function() bookmark.remove("") end, { desc = "Remove bookmark" })
        vim.keymap.set("n", "ml", function() bookmark.list() end, { desc = "List bookmarks" })
        vim.keymap.set("n", "ms", function() bookmark.search("") end, { desc = "Search bookmarks" })
      end,
    }
  else
    return {
      "nvim-bookmarks",
      event = "VeryLazy",
      config = function()
        require("bookmarks").setup()
      end,
    }
  end
end

M.has_zig = function()
  local result = vim.fn.system({ "zig", "version" })
  return vim.v.shell_error == 0
end

M.has_cli = has_cli

M.get_cli_path = get_cli_path

return M
