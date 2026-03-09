# 04 - Plugins

Complete guide to all plugins in this configuration.

## mini.nvim Modules (25+)

### Text Editing

| Module | Purpose | Keymaps |
|--------|---------|---------|
| **mini.ai** | Text objects | `aa`, `ia`, `af`, `if` |
| **mini.comment** | Toggle comments | `gcc`, `gbc` |
| **mini.surround** | Surround operations | `gsa`, `gsd`, `gsr` |
| **mini.pairs** | Auto pairs | Automatic |
| **mini.operators** | Text operators | `ge`, `gx`, `gm`, `gr` |
| **mini.move** | Move selections | `J`, `K`, `<`, `>` |
| **mini.align** | Text alignment | `ga`, `gA` |
| **mini.splitjoin** | Split/join args | `gj` |

### Navigation

| Module | Purpose | Keymaps |
|--------|---------|---------|
| **mini.bracketed** | Bracket navigation | `[x`, `]x` |
| **mini.jump** | Jump to char | `;`, `,` |
| **mini.files** | File explorer | `<leader>e` |
| **mini.pick** | Fuzzy finder | `<leader>f/g/b` |
| **mini.visits** | File visits | Automatic |

### Appearance

| Module | Purpose | Keymaps |
|--------|---------|---------|
| **mini.hues** | Colorschemes | `:colorscheme` |
| **mini.icons** | Icon provider | Automatic |
| **mini.indentscope** | Indent guides | Automatic |
| **mini.statusline** | Status line | Automatic |
| **mini.tabline** | Tab line | Automatic |
| **mini.cursorword** | Highlight word | Automatic |
| **mini.trailspace** | Trailing space | Automatic |
| **mini.hipatterns** | Pattern highlight | Automatic |
| **mini.map** | Minimap | `<leader>mm` |
| **mini.animate** | Animations | Automatic |

### Workflow

| Module | Purpose | Keymaps |
|--------|---------|---------|
| **mini.sessions** | Sessions | `<leader>ss/sl/sd` |
| **mini.notify** | Notifications | Automatic |
| **mini.clue** | Key hints | Automatic |
| **mini.bufremove** | Buffer removal | `<leader>bd` |
| **mini.diff** | Git diff | `[g`, `]g` |

---

## External Plugins

### which-key.nvim
**Source**: `folke/which-key.nvim`

Displays keybinding popups.

**Features**:
- Leader key hints
- Built-in command help
- Customizable groups

---

### nvim-treesitter
**Source**: `nvim-treesitter/nvim-treesitter`

Syntax highlighting and textobjects.

**Features**:
- Syntax highlighting
- Incremental selection
- Indentation
- Textobjects

**Commands**:
```lua
:TSInstall all       -- Install all parsers
:TSInstall lua       -- Install specific
:TSUpdate            -- Update parsers
```

---

### nvim-lspconfig
**Source**: `neovim/nvim-lspconfig`

LSP configuration.

**Features**:
- LSP server setup
- Keymap helpers
- Configuration templates

**Commands**:
```lua
:LspInfo             -- Show LSP status
:LspRestart          -- Restart LSP
:LspLog              -- View logs
```

---

### Mason
**Source**: `williamboman/mason.nvim`

Package manager for LSP servers.

**Features**:
- LSP server installation
- DAP installation
- Linter installation

**Commands**:
```lua
:Mason               -- Open UI
:MasonInstall <pkg>  -- Install package
```

---

### nvim-cmp
**Source**: `hrsh7th/nvim-cmp`

Autocompletion engine.

**Features**:
- LSP completion
- Snippet completion
- Buffer completion
- Path completion

**Keymaps**:
- `<C-n>` - Next item
- `<C-p>` - Previous item
- `<C-Space>` - Complete
- `<CR>` - Confirm

---

### LuaSnip
**Source**: `L3MON4D3/LuaSnip`

Snippet engine.

**Features**:
- VSCode snippet support
- Custom snippets
- Tab stops

---

### gitsigns.nvim
**Source**: `lewis6991/gitsigns.nvim`

Git signs in gutter.

**Features**:
- Added/changed/deleted signs
- Inline blame
- Hunk navigation

**Keymaps**:
- `[g` - Previous hunk
- `]g` - Next hunk

---

### todo-comments.nvim
**Source**: `folke/todo-comments.nvim`

Highlight TODO comments.

**Features**:
- TODO/FIXME/HACK/NOTE
- Search integration
- Custom keywords

---

### nvim-colorizer.lua
**Source**: `NvChad/nvim-colorizer.lua`

Color preview.

**Features**:
- Hex colors
- RGB/HSL colors
- CSS colors
- Tailwind colors

---

### better-escape.nvim
**Source**: `max397574/better-escape.nvim`

Better escape mapping.

**Features**:
- jk/jj/kj to escape
- Configurable timeout
- No delay

---

### blame.nvim
**Source**: `FabijanZulj/blame.nvim`

Git blame in virtual text.

**Features**:
- Inline blame
- Toggle blame
- Custom format

**Keymaps**:
- `<leader>gb` - Show blame
- `<leader>gB` - Toggle blame

---

## Local Plugins

### profile-picker
**Location**: `lua/plugins/local/profile-picker/`

Fuzzy search and switch profiles.

**Features**:
- Profile list with mini.pick
- Preview profile config
- Switch on selection
- Current profile indicator

**Keymaps**:
- `<leader>pp` - Open picker
- `<leader>pc` - Show current

**Commands**:
- `:ProfilePicker` - Open picker

---

## Plugin Configuration

### Adding Plugins

In profile's `init.lua`:

```lua
MiniDeps.setup({
  packages = {
    {
      source = "author/plugin.nvim",
      depends = {
        "author/dependency",
      },
    },
  },
})
```

### Configuring Plugins

Create config in `lua/plugins/`:

```lua
-- lua/plugins/my-plugin.lua
return {
  "author/plugin.nvim",
  config = function()
    require("plugin").setup({
      -- your config
    })
  end,
}
```

### Removing Plugins

```lua
:lua MiniDeps.remove("author/plugin.nvim")
```

### Updating Plugins

```lua
:lua MiniDeps.update()
:lua MiniDeps.update("author/plugin.nvim")
```

---

## Related Documents

- **[01 - Introduction](01-introduction.md)** - Overview
- **[03 - Profiles](03-profiles.md)** - Profile system
- **[05 - Keybindings](05-keybindings.md)** - Shortcuts
- **[06 - mini.deps](06-mini-deps.md)** - Plugin management
