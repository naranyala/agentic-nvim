# 06 - mini.deps Guide

Complete guide to using `mini.deps` for plugin management.

## Overview

`mini.deps` is the plugin manager from mini.nvim.

**Features**:
- Simple API
- Automatic dependencies
- No external tools
- Fast performance

---

## Basic Usage

### Setup

```lua
MiniDeps = require("mini.deps")

MiniDeps.setup({
  packages = {
    {
      source = "echasnovski/mini.nvim",
      branch = "stable",
    },
  },
})
```

### Add Plugin

```lua
MiniDeps.add({
  source = "author/plugin.nvim",
})
```

### Add with Dependencies

```lua
MiniDeps.add({
  source = "author/plugin.nvim",
  depends = {
    "author/dependency1",
    "author/dependency2",
  },
})
```

---

## Commands

| Command | Description |
|---------|-------------|
| `:lua MiniDeps.add({...})` | Add plugin(s) |
| `:lua MiniDeps.remove("name")` | Remove plugin |
| `:lua MiniDeps.update()` | Update all |
| `:lua MiniDeps.update("name")` | Update specific |
| `:lua MiniDeps.sync()` | Sync all |
| `:lua MiniDeps.summary()` | List plugins |
| `:lua MiniDeps.check_updates()` | Check updates |

---

## Installation

### Bootstrap mini.nvim

Add to `init.lua`:

```lua
local MiniDepsPath = vim.fn.stdpath("data") .. "/site/pack/deps/start/mini.nvim"

if not vim.loop.fs_stat(MiniDepsPath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch",
    "stable",
    "https://github.com/echasnovski/mini.nvim",
    MiniDepsPath,
  })
end

vim.opt.rtp:prepend(MiniDepsPath)
require("mini.nvim")
```

### First-Time Setup

```lua
MiniDeps = require("mini.deps")

MiniDeps.setup({
  packages = {
    {
      source = "echasnovski/mini.nvim",
      branch = "stable",
    },
    {
      source = "folke/which-key.nvim",
    },
  },
})
```

---

## Configuration

### Setup Options

```lua
MiniDeps.setup({
  packages = {
    {
      source = "author/plugin.nvim",
      branch = "stable",
      depends = {
        "author/dep1",
      },
    },
  },
  
  hooks = {
    pre_install = function(pkg) end,
    post_install = function(pkg) end,
  },
  
  output = {
    enabled = true,
  },
})
```

### Plugin Options

```lua
{
  source = "author/plugin.nvim",  -- Required
  branch = "stable",              -- Optional
  depends = {                     -- Optional
    "author/dep1",
  },
  config = function()             -- Optional
    require("plugin").setup()
  end,
}
```

---

## Managing Plugins

### Add Single Plugin

```lua
:lua MiniDeps.add({ source = "author/plugin.nvim" })
```

### Add Multiple Plugins

```lua
:lua MiniDeps.add({
  { source = "author/plugin1.nvim" },
  { source = "author/plugin2.nvim" },
})
```

### Remove Plugin

```lua
:lua MiniDeps.remove("author/plugin.nvim")
```

### Update All

```lua
:lua MiniDeps.update()
```

### Update Specific

```lua
:lua MiniDeps.update("author/plugin.nvim")
```

### Sync All

```lua
:lua MiniDeps.sync()
```

### List Installed

```lua
:lua MiniDeps.summary()
```

---

## Local Plugins

### Create Structure

```
lua/plugins/local/my-plugin/
└── init.lua
```

### Local Plugin Template

```lua
-- lua/plugins/local/my-plugin/init.lua
local M = {}

function M.setup()
  vim.keymap.set("n", "<leader>x", function()
    print("Hello from local plugin!")
  end)
end

return M
```

### Add to mini.deps

```lua
MiniDeps.setup({
  packages = {
    {
      source = "local/my-plugin",
    },
  },
})

-- Load
require("plugins.local.my-plugin").setup()
```

---

## Profile-Specific Plugins

### In Profile init.lua

```lua
MiniDeps = require("mini.deps")

MiniDeps.setup({
  packages = {
    {
      source = "echasnovski/mini.nvim",
      branch = "stable",
    },
    {
      source = "neovim/nvim-lspconfig",
      depends = {
        "williamboman/mason.nvim",
      },
    },
  },
})

-- Load configs
require("plugins.mini-core")
require("plugins.lsp")
```

---

## Troubleshooting

### Plugin Not Installing

```bash
# Manual install
git clone --depth 1 \
  https://github.com/author/plugin.nvim \
  ~/.local/share/nvim/site/pack/deps/opt/plugin.nvim
```

### Dependency Issues

```lua
:lua MiniDeps.summary()
:lua MiniDeps.remove("author/plugin.nvim")
:lua MiniDeps.add({ source = "author/plugin.nvim" })
```

### Update Fails

```lua
:lua MiniDeps.update({ force = true })
```

### Clean Installation

```lua
:lua MiniDeps.remove_all()
:lua MiniDeps.sync()
```

---

## Migration from lazy.nvim

### lazy.nvim

```lua
require("lazy").setup({
  {
    "author/plugin.nvim",
    dependencies = { "author/dep" },
    config = function()
      require("plugin").setup()
    end,
  },
})
```

### mini.deps

```lua
MiniDeps = require("mini.deps")

MiniDeps.setup({
  packages = {
    {
      source = "author/plugin.nvim",
      depends = { "author/dep" },
    },
  },
})

-- Configure separately
require("plugin").setup()
```

---

## Best Practices

### 1. Pin Versions

```lua
MiniDeps.setup({
  packages = {
    {
      source = "echasnovski/mini.nvim",
      branch = "stable",
    },
  },
})
```

### 2. Group Related Plugins

```lua
{
  source = "neovim/nvim-lspconfig",
  depends = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  },
}
```

### 3. Use Local Plugins

```
lua/plugins/local/
├── profile-picker/
├── custom-commands/
└── my-snippets/
```

### 4. Sync Regularly

```lua
vim.keymap.set("n", "<leader>pu", function()
  MiniDeps.sync()
end, { desc = "Update plugins" })
```

---

## Related Documents

- **[01 - Introduction](01-introduction.md)** - Overview
- **[02 - Installation](02-installation.md)** - Setup guide
- **[04 - Plugins](04-plugins.md)** - Plugin guide
- **[07 - Troubleshooting](07-troubleshooting.md)** - Issues
