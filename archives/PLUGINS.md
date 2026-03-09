# Plugin Manifest
# This file documents all plugins used in the configuration

## Core Plugins (All Profiles)

| Plugin | Repository | Purpose |
|--------|-----------|---------|
| mini.nvim | echasnovski/mini.nvim | Core library (25+ modules) |
| oil.nvim | stevearc/oil.nvim | File explorer |
| which-key.nvim | folke/which-key.nvim | Keybinding hints |

## System Profile (C/Rust)

### LSP & Completion
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| nvim-lspconfig | neovim/nvim-lspconfig | LSP configuration |
| mason.nvim | williamboman/mason.nvim | Package manager |
| mason-lspconfig.nvim | williamboman/mason-lspconfig.nvim | Mason integration |
| nvim-cmp | hrsh7th/nvim-cmp | Autocompletion |
| cmp-nvim-lsp | hrsh7th/cmp-nvim-lsp | LSP completion source |
| cmp-buffer | hrsh7th/cmp-buffer | Buffer completion |
| cmp-path | hrsh7th/cmp-path | Path completion |
| LuaSnip | L3MON4D3/LuaSnip | Snippet engine |
| cmp_luasnip | saadparwaiz1/cmp_luasnip | Snippet completion |
| friendly-snippets | rafamadriz/friendly-snippets | Snippet collection |

### Syntax & Treesitter
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| nvim-treesitter | nvim-treesitter/nvim-treesitter | Syntax highlighting |
| nvim-treesitter-textobjects | nvim-treesitter/nvim-treesitter-textobjects | Treesitter textobjects |

### Rust-Specific
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| rust-tools.nvim | simrat39/rust-tools.nvim | Rust IDE tools |
| crates.nvim | Saecki/crates.nvim | Cargo.toml management |

### C/C++-Specific
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| clangd_extensions.nvim | p00f/clangd_extensions.nvim | Enhanced clangd |

### Debugging
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| nvim-dap | mfussenegger/nvim-dap | Debug adapter protocol |
| nvim-dap-ui | rcarriga/nvim-dap-ui | DAP UI |
| nvim-dap-virtual-text | theHamsta/nvim-dap-virtual-text | Virtual text for DAP |

### Git & Diagnostics
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| gitsigns.nvim | lewis6991/gitsigns.nvim | Git signs |
| trouble.nvim | folke/trouble.nvim | Diagnostics viewer |
| nvim-web-devicons | nvim-tree/nvim-web-devicons | Icons |

### Dependencies
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| plenary.nvim | nvim-lua/plenary.nvim | Lua utility library |

---

## Web Profile (TypeScript/Angular)

### LSP & Completion
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| nvim-lspconfig | neovim/nvim-lspconfig | LSP configuration |
| mason.nvim | williamboman/mason.nvim | Package manager |
| mason-lspconfig.nvim | williamboman/mason-lspconfig.nvim | Mason integration |
| nvim-cmp | hrsh7th/nvim-cmp | Autocompletion |
| cmp-nvim-lsp | hrsh7th/cmp-nvim-lsp | LSP completion source |
| cmp-buffer | hrsh7th/cmp-buffer | Buffer completion |
| cmp-path | hrsh7th/cmp-path | Path completion |
| cmp-cmdline | hrsh7th/cmp-cmdline | Command line completion |
| LuaSnip | L3MON4D3/LuaSnip | Snippet engine |
| cmp_luasnip | saadparwaiz1/cmp_luasnip | Snippet completion |
| friendly-snippets | rafamadriz/friendly-snippets | Snippet collection |

### Syntax & Treesitter
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| nvim-treesitter | nvim-treesitter/nvim-treesitter | Syntax highlighting |
| nvim-treesitter-textobjects | nvim-treesitter/nvim-treesitter-textobjects | Treesitter textobjects |

### Web-Specific
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| package-info.nvim | vuki656/package-info.nvim | npm package info |
| nvim-colorizer.lua | NvChad/nvim-colorizer.lua | Color preview |

### Git & Diagnostics
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| gitsigns.nvim | lewis6991/gitsigns.nvim | Git signs |
| trouble.nvim | folke/trouble.nvim | Diagnostics viewer |
| nvim-web-devicons | nvim-tree/nvim-web-devicons | Icons |

### Dependencies
| Plugin | Repository | Purpose |
|--------|-----------|---------|
| nui.nvim | MunifTanjim/nui.nvim | UI components |

---

## Local Plugins

| Plugin | Location | Purpose |
|--------|----------|---------|
| profile-picker | lua/plugins/local/profile-picker | Profile switcher |

---

## Installation

### Automated Installation

```bash
# Install all plugins
./install-plugins.sh all

# Install for specific profile
./install-plugins.sh system
./install-plugins.sh web
```

### Manual Installation

```bash
# Clone plugin repository
git clone --depth 1 <repository-url> \
  ~/.local/share/nvim/site/pack/deps/start/<plugin-name>
```

### After Installation

1. Start Neovim: `nvim`
2. Install language servers: `:Mason`
3. Install Treesitter parsers: `:TSInstall all`
