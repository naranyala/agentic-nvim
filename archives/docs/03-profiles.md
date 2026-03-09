# 03 - Profiles

Complete guide to the profile system.

## Overview

Profiles allow you to switch between different Neovim configurations instantly. Each profile is optimized for specific tasks.

## Available Profiles

| Profile | Description | Startup | Best For |
|---------|-------------|---------|----------|
| **default** | Full mini.nvim setup | ~50ms | Daily driving |
| **minimal** | Core editing only | ~30ms | Quick edits, servers |
| **full** | Everything + LSP | ~150ms | Full development |
| **lazy** | Pure Neovim | ~10ms | Ultra-fast startup |
| **system** | C/C++/Rust/Go | ~100ms | Systems programming |
| **web** | JS/TS/CSS/HTML | ~100ms | Web development |

---

## Profile Management

### Command Line

```bash
# List all profiles
./profile.sh list

# Show current profile
./profile.sh current

# Switch profile
./profile.sh switch <name>

# Create new profile
./profile.sh create <name>

# Delete profile
./profile.sh delete <name>
```

### In Neovim

```lua
-- Open profile picker (fuzzy search)
<leader>pp

-- Show current profile
<leader>pc

-- Command
:ProfilePicker

-- Switch (requires restart)
:lua require("config.loader").switch_profile("system")

-- Load in current session
:lua require("config.loader").load_profile("system")
```

### Environment Variable

```bash
# Temporary profile for one session
NVIM_PROFILE=minimal nvim
NVIM_PROFILE=system nvim main.c
```

---

## Profile Details

### default

**Location**: `lua/profiles/default/init.lua`

**Plugins**:
- mini.nvim (all 25+ modules)
- which-key.nvim
- Custom profile-picker

**Best For**: General editing, daily driving

**Features**:
- Complete mini.nvim experience
- File explorer, fuzzy finder
- Sessions, notifications
- No LSP or Treesitter

---

### minimal

**Location**: `lua/profiles/minimal/init.lua`

**Plugins**:
- mini.nvim (10 essential modules)
- which-key.nvim

**Best For**: Quick edits, remote servers

**Features**:
- Ultra-fast startup
- Essential editing only
- Low resource usage

---

### full

**Location**: `lua/profiles/full/init.lua`

**Plugins**:
- mini.nvim (all modules)
- nvim-treesitter + textobjects
- nvim-lspconfig + Mason
- nvim-cmp + sources
- LuaSnip + snippets
- gitsigns.nvim
- which-key.nvim
- todo-comments.nvim
- nvim-colorizer.lua
- blame.nvim
- tokyonight.nvim

**Best For**: Full development work

**Features**:
- Complete IDE-like experience
- Full LSP support
- Treesitter highlighting
- Autocompletion
- Git integration

---

### lazy

**Location**: `lua/profiles/lazy/init.lua`

**Plugins**: None

**Best For**: Ultra-fast startup, minimal systems

**Features**:
- Pure Neovim
- Basic options
- Essential keymaps
- No plugin loading

---

### system

**Location**: `lua/profiles/system/init.lua`

**Plugins**:
- mini.nvim (all modules)
- nvim-treesitter (C, C++, Rust, Go)
- nvim-lspconfig + Mason
- gitsigns.nvim
- which-key.nvim

**LSP Servers**:
- clangd (C/C++)
- rust_analyzer (Rust)
- gopls (Go)
- lua_ls (Lua)
- bashls (Bash)

**Best For**: Systems programming

---

### web

**Location**: `lua/profiles/web/init.lua`

**Plugins**:
- mini.nvim (all modules)
- nvim-treesitter (web languages)
- nvim-lspconfig + Mason
- nvim-cmp + sources
- gitsigns.nvim
- which-key.nvim

**LSP Servers**:
- tsserver (TypeScript/JavaScript)
- cssls (CSS)
- html (HTML)
- jsonls (JSON)
- yamlls (YAML)
- tailwindcss (Tailwind)

**Best For**: Web development

---

## Creating Custom Profiles

### Step 1: Create

```bash
./profile.sh create my-profile
```

### Step 2: Edit

Edit `lua/profiles/my-profile/init.lua`:

```lua
-- Load base configuration
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Setup mini.deps
MiniDeps = require("mini.deps")
MiniDeps.setup({
  packages = {
    {
      source = "echasnovski/mini.nvim",
      branch = "stable",
    },
    -- Add your plugins
    { source = "folke/which-key.nvim" },
  },
})

-- Configure modules
require("mini.icons").setup()
require("mini.indentscope").setup()

-- Set colorscheme
vim.cmd.colorscheme("minicyan")
```

### Step 3: Switch

```bash
./profile.sh switch my-profile
```

---

## Profile Comparison

| Feature | default | minimal | full | lazy | system | web |
|---------|---------|---------|------|------|--------|-----|
| mini.nvim core | ✓ | ✓ | ✓ | ✗ | ✓ | ✓ |
| mini.nvim workflow | ✓ | ✗ | ✓ | ✗ | ✓ | ✓ |
| Treesitter | ✗ | ✗ | ✓ | ✗ | ✓ | ✓ |
| LSP | ✗ | ✗ | ✓ | ✗ | ✓ | ✓ |
| Completion | ✗ | ✗ | ✓ | ✗ | ✗ | ✓ |
| Git tools | ✗ | ✗ | ✓ | ✗ | ✓ | ✓ |
| Which-key | ✓ | ✓ | ✓ | ✗ | ✓ | ✓ |
| Startup | ~50ms | ~30ms | ~150ms | ~10ms | ~100ms | ~100ms |

---

## Use Cases

### Quick Config Edit
```bash
./profile.sh switch minimal
nvim ~/.config/nvim/init.lua
```

### C++ Development
```bash
./profile.sh switch system
nvim src/main.cpp
```

### Web Development
```bash
./profile.sh switch web
nvim src/App.tsx
```

### Remote Server
```bash
./profile.sh switch lazy
```

### Full IDE Experience
```bash
./profile.sh switch full
```

---

## Related Documents

- **[01 - Introduction](01-introduction.md)** - Overview
- **[02 - Installation](02-installation.md)** - Setup guide
- **[05 - Keybindings](05-keybindings.md)** - Shortcuts
- **[07 - Troubleshooting](07-troubleshooting.md)** - Issues
