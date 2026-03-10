# Configuration Guide

## Overview

This project provides 5 distinct Neovim configurations with a dual-plugin architecture supporting both Lua and Zig-based plugins. Zig plugins are first-class citizens - they are the default choice, with Lua plugins serving as fallback.

## Architecture

```
options/
├── plugins/              # Unified plugin interface
│   ├── init.lua         # Entry point
│   └── profiles.lua     # Profile definitions
├── lua-plugins/         # Lua-based plugins (fallback)
└── zig-plugins/        # Zig-based plugins (first citizen)
```

## Config Profiles

### minimal

**File:** `options/plugins/profiles.lua`

**Features:**
- Colorscheme (Tokyonight)
- Oil.nvim file explorer
- Telescope fuzzy finder
- Basic LSP (no autocomplete)
- Treesitter syntax highlighting
- Status line (Lualine)
- Bookmark system (CLI-based)

**Best for:** Remote servers, quick edits, minimalists

**Startup time:** ~50ms

---

### balanced

**File:** `options/plugins/profiles.lua`

**Features:** (everything in minimal, plus)
- Which-key popup
- LSP with autocomplete (cmp)
- Git signs
- Auto pairs
- Comment toggles
- Surround operations
- Bookmark integration

**Best for:** Daily driving, most users

**Startup time:** ~100ms

---

### ide

**File:** `options/plugins/profiles.lua`

**Features:** (everything in balanced, plus)
- Notifications (nvim-notify)
- Telescope with fzf native
- Multiple LSP servers (lua, python, typescript)
- Buffer line (tab bar)
- LSP kind icons
- Full bookmark support

**Best for:** Full IDE experience, heavy development

**Startup time:** ~200ms

---

### performance

**File:** `options/plugins/profiles.lua`

**Features:**
- Lightweight colorscheme (Nightfox)
- Oil.nvim (minimal config)
- Lazy-loaded LSP
- Minimal Treesitter
- Ultra-light status line (no icons)
- Disabled providers

**Best for:** Old hardware, large codebases

**Startup time:** ~40ms

---

### tpope-classic

**File:** `options/plugins/profiles.lua`

**Features:**
- All tpope plugins (surround, commentary, fugitive, rsi, unimpaired, repeat)
- Oil.nvim
- Telescope
- Basic LSP
- Treesitter

**Best for:** Vim purists, muscle memory

**Startup time:** ~80ms

---

## Switching Between Lua and Zig Plugins

By default, profiles use Zig plugins. To force Lua plugins:

```lua
-- In your init.lua
require("options.plugins.profiles").ide({ zig = false })
```

To check Zig availability:

```lua
local is_zig = require("options.plugins").is_zig_available()
```

## Switching Configs

### Temporary (single session)
```bash
NVIM_CONFIG=ide nvim
```

### Permanent
```bash
# Add to ~/.bashrc or ~/.zshrc
export NVIM_CONFIG=balanced
```

### Verify current config
Inside Neovim:
```lua
:lua print(vim.env.NVIM_CONFIG or "balanced")
```

## Creating Custom Profiles

Edit `options/plugins/profiles.lua` to add custom profiles:

```lua
M.my_custom = function(opts)
  opts = opts or {}
  local use_zig = opts.zig ~= false

  -- ... configuration
end
```
