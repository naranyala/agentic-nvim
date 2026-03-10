-- =============================================================================
-- Lua Plugins - UI
-- =============================================================================

local M = {}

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

return M
