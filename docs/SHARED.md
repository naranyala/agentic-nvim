# Shared Modules

The `options/` directory contains the unified plugin system with both Lua and Zig plugins.

## Architecture

### options/plugins/

The unified plugin interface that provides both Zig and Lua plugin support.

```lua
local plugins = require("options.plugins")
```

**Features:**
- `plugins.zig` - Zig-based plugins (first citizen)
- `plugins.lua` - Lua-based plugins (fallback)
- `plugins.profiles` - All configuration profiles
- `plugins.select` - Auto-select based on availability

### options/lua-plugins/

Traditional Lua-based Neovim plugins.

## bootstrap.lua

Bootstraps lazy.nvim plugin manager.

```lua
require("options.lua-plugins.bootstrap").bootstrap()
```

**What it does:**
- Checks if lazy.nvim is installed
- Clones from GitHub if missing
- Adds to runtime path

---

## config.lua

Configures common Neovim editor options.

```lua
require("options.lua-plugins.config").setup({
  split = true,        -- Enable splitright/splitbelow
  clipboard = true,    -- Use system clipboard
  minimal = true,      -- Disable providers
  updatetime = 250,    -- Custom updatetime
})
```

**Options set:**
- Line numbers (relative + absolute)
- Tab settings (2 spaces, expandtab)
- Search behavior (ignorecase, smartcase, hlsearch)
- Appearance (termguicolors, signcolumn)
- Optional: split behavior, clipboard, providers

---

## keymaps.lua

Provides buffer-local keymap helpers for LSP and Git signs.

```lua
local keymaps = require("options.lua-plugins.keymaps")

-- In LSP on_attach
keymaps.lsp(bufnr)

-- In Gitsigns on_attach
keymaps.gitsigns(bufnr)
```

**LSP keymaps:**
| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gr` | Find references |
| `K` | Hover documentation |
| `<leader>ca` | Code action |
| `<leader>rn` | Rename symbol |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |

**Gitsigns keymaps:**
| Key | Action |
|-----|--------|
| `[h` | Previous hunk |
| `]h` | Next hunk |
| `<leader>hs` | Stage hunk |
| `<leader>hr` | Reset hunk |

---

## Plugin Modules

### colorscheme.lua

```lua
plugins.colorscheme.tokyonight
plugins.colorscheme.nightfox
```

### ui.lua

```lua
plugins.ui.which_key
plugins.ui.notify
plugins.ui.bufferline
plugins.ui.lualine()
```

### editor.lua

```lua
plugins.editor.oil
plugins.editor.autopairs
plugins.editor.comment
plugins.editor.surround
```

### lsp.lua

```lua
plugins.lsp({ servers = { "lua_ls", "pyright" } })
```

### treesitter.lua

```lua
plugins.treesitter({ languages = { "lua", "zig" } })
```

### telescope.lua

```lua
plugins.telescope({ recent = true, fzf = true })
```

### git.lua

```lua
plugins.git.gitsigns()
```

### bookmark.lua

```lua
plugins.bookmark()
```

### tpope.lua

```lua
unpack(plugins.tpope)
```

---

## Example: Creating a Custom Config

```lua
-- options/my-custom.lua
require("options.lua-plugins.bootstrap").bootstrap()
require("options.lua-plugins.config").setup({ split = true, clipboard = true })

local plugins = require("options.plugins")

require("lazy").setup({
  plugins.colorscheme.tokyonight,
  plugins.editor.oil,
  plugins.telescope({ recent = true }),
  plugins.lsp({ servers = { "lua_ls", "pyright", "gopls" } }),
  plugins.treesitter({ languages = { "lua", "go", "zig" } }),
  plugins.git.gitsigns(),
  plugins.ui.lualine(),
  plugins.editor.autopairs,
  plugins.bookmark(),
}, {
  defaults = { lazy = true },
  install = { colorscheme = { "tokyonight" } },
})
```

Then use with:
```bash
NVIM_CONFIG=my-custom nvim
```
