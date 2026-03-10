-- =============================================================================
-- Lua Plugins - Bookmark Integration
-- =============================================================================

local M = {}

M.bookmark = function(opts)
  opts = opts or {}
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

      bookmark.jump = function(id)
        id = id or vim.fn.input("Bookmark ID to jump: ")
        if id and id ~= "" then
          local cmd = string.format("nvim-bookmark search %s", id)
          local output = vim.fn.system(cmd)
          local parts = {}
          for part in output:gmatch("[^%s]+") do
            table.insert(parts, part)
          end
          if #parts >= 2 then
            local filepath = parts[1]
            local line = tonumber(parts[2]) or 1
            vim.cmd("edit +" .. line .. " " .. filepath)
          end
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

      vim.api.nvim_create_user_command("BookmarkJump", function(opts)
        bookmark.jump(opts.args)
      end, { nargs = "?", desc = "Jump to bookmark" })

      vim.keymap.set("n", "ma", function() bookmark.add("") end, { desc = "Add bookmark" })
      vim.keymap.set("n", "md", function() bookmark.remove("") end, { desc = "Remove bookmark" })
      vim.keymap.set("n", "ml", function() bookmark.list() end, { desc = "List bookmarks" })
      vim.keymap.set("n", "ms", function() bookmark.search("") end, { desc = "Search bookmarks" })
      vim.keymap.set("n", "mj", function() bookmark.jump("") end, { desc = "Jump to bookmark" })
    end,
  }
end

return M
