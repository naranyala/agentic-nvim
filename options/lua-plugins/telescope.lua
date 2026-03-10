-- =============================================================================
-- Lua Plugins - Telescope
-- =============================================================================

local M = {}

M.telescope = function(opts)
  opts = opts or {}
  return {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim", opts.fzf and "nvim-telescope/telescope-fzf-native.nvim" or nil },
    build = opts.fzf and "make" or nil,
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
      opts.recent and { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" } or nil,
      opts.symbols and { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Symbols" } or nil,
      opts.help and { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help" } or nil,
    },
    config = function()
      local defaults = { file_ignore_patterns = { "node_modules", ".git" } }
      if opts.ignore_patterns then
        for _, pattern in ipairs(opts.ignore_patterns) do
          table.insert(defaults.file_ignore_patterns, pattern)
        end
      end
      require("telescope").setup({
        extensions = opts.fzf and { fzf = {} } or nil,
        defaults = defaults,
      })
      if opts.fzf then
        require("telescope").load_extension("fzf")
      end
    end,
  }
end

return M
