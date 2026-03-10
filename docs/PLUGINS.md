# Plugin Reference

## Plugin Architecture

This project uses a dual-plugin system:
- **Zig Plugins**: Native CLI tools written in Zig (first citizen, default)
- **Lua Plugins**: Traditional Neovim plugins written in Lua (fallback)

Zig plugins are checked first, falling back to Lua plugins when native tools are unavailable.

---

## UI & Appearance

### tokyonight.nvim
**Purpose:** Colorscheme
**Used in:** minimal, balanced, ide, tpope-classic
```lua
plugins.colorscheme.tokyonight
```

### nightfox.nvim
**Purpose:** Lightweight colorscheme
**Used in:** performance
```lua
plugins.colorscheme.nightfox
```

### lualine.nvim
**Purpose:** Status line
**Used in:** all configs
```lua
plugins.ui.lualine({ theme = "tokyonight", icons = true })
```

### which-key.nvim
**Purpose:** Keybinding popup
**Used in:** balanced, ide
```lua
plugins.ui.which_key
```

### nvim-notify
**Purpose:** Pretty notifications
**Used in:** ide
```lua
plugins.ui.notify
```

### bufferline.nvim
**Purpose:** Tab/buffer bar
**Used in:** ide
```lua
plugins.ui.bufferline
```

---

## File Navigation

### oil.nvim
**Purpose:** File explorer (edit files like a buffer)
**Used in:** all configs
```lua
plugins.editor.oil
```

**Key:** `<leader>e`

### telescope.nvim
**Purpose:** Fuzzy finder
**Used in:** all configs
```lua
plugins.telescope({
  recent = true,
  symbols = true,
  help = true,
  fzf = true,
  ignore_patterns = { "node_modules", ".git" }
})
```

**Keys:**
- `<leader>ff` - Find files
- `<leader>fg` - Live grep
- `<leader>fb` - Buffers

---

## Language Support

### nvim-lspconfig
**Purpose:** LSP client configuration
**Used in:** all configs
```lua
plugins.lsp({
  servers = { "lua_ls", "pyright", "tsserver" },
  cmp = true,
  lspkind = true
})
```

**Features:**
- Go to definition (`gd`)
- Find references (`gr`)
- Hover (`K`)
- Code actions (`<leader>ca`)
- Rename (`<leader>rn`)

### nvim-cmp
**Purpose:** Autocompletion
**Used in:** balanced, ide (when `cmp = true`)

### nvim-treesitter
**Purpose:** Syntax highlighting and indentation
**Used in:** all configs
```lua
plugins.treesitter({
  languages = { "lua", "zig", "vim", "javascript", "typescript", "python" },
  indent = true
})
```

---

## Git Integration

### gitsigns.nvim
**Purpose:** Git hunks in sign column
**Used in:** balanced, ide, performance
```lua
plugins.git.gitsigns()
```

**Keys:**
- `[h` / `]h` - Previous/next hunk
- `<leader>hs` - Stage hunk
- `<leader>hr` - Reset hunk

---

## Editing Helpers

### nvim-autopairs
**Purpose:** Auto-close brackets/quotes
**Used in:** balanced, ide
```lua
plugins.editor.autopairs
```

### Comment.nvim
**Purpose:** Toggle comments
**Used in:** balanced, ide
```lua
plugins.editor.comment
```

**Key:** `gc` + motion

### nvim-surround
**Purpose:** Add/change/delete surrounding characters
**Used in:** balanced, ide
```lua
plugins.editor.surround
```

**Keys:**
- `ys` + motion + char - Add surround
- `ds` + char - Delete surround
- `cs` + old + new - Change surround

---

## Bookmark System

### nvim-bookmark (Zig CLI)
**Purpose:** Persistent line bookmarks with fuzzy search
**Used in:** balanced, ide

```lua
plugins.bookmark()
```

**Keybindings:**
| Key | Action |
|-----|--------|
| `ma` | Add bookmark at current line |
| `md` | Remove bookmark |
| `ml` | List bookmarks |
| `ms` | Search bookmarks |
| `mj` | Jump to bookmark |

**CLI Commands:**
```bash
nvim-bookmark add src/main.zig 42 "important function"
nvim-bookmark search main
nvim-bookmark list
nvim-bookmark remove 1
```

---

## TPope Plugins (tpope-classic only)

| Plugin | Purpose |
|--------|---------|
| vim-surround | Surround operations |
| vim-commentary | Comment toggling |
| vim-fugitive | Git commands |
| vim-rsi | Readline in insert mode |
| vim-unimpaired | [] navigation mappings |
| vim-repeat | Better repeat (`.`) |

```lua
unpack(plugins.tpope)
```

---

## Zig CLI Tools

The project includes native CLI tools for enhanced performance:

| Tool | Description |
|------|-------------|
| `nvim-fuzzy` | Fast fuzzy finder |
| `nvim-grep` | Fast grep/search |
| `nvim-pick` | File picker |
| `nvim-task` | Task runner |
| `nvim-buffer` | Buffer manager |
| `nvim-lsp` | LSP client |
| `nvim-bookmark` | Persistent bookmarks |

---

## Plugin Matrix

| Plugin | minimal | balanced | ide | performance | tpope |
|--------|---------|----------|-----|-------------|-------|
| tokyonight | X | X | X | | X |
| nightfox | | | | X | |
| oil | X | X | X | X | X |
| telescope | X | X | X | X | X |
| lsp | X | X | X | X | X |
| cmp | | X | X | | |
| treesitter | X | X | X | X | X |
| lualine | X | X | X | X | X |
| gitsigns | | X | X | X | |
| which-key | | X | X | | |
| notify | | | X | | |
| bufferline | | | X | | |
| autopairs | | X | X | | |
| comment | | X | X | | |
| surround | | X | X | | |
| bookmark | | X | X | | |
| tpope | | | | | X |
