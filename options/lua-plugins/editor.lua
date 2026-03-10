-- =============================================================================
-- Lua Plugins - Editor Utilities
-- =============================================================================

local M = {}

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

return M
