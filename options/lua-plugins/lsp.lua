-- =============================================================================
-- Lua Plugins - LSP
-- =============================================================================

local keymaps = require("options.lua-plugins.keymaps")

local M = {}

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
          keymaps.lsp(args.buf)
        end,
      })
    end,
  }
end

return M
