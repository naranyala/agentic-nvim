# 01 - Introduction

Welcome to the Pure mini.nvim Configuration!

## What is This?

This is a **100% mini.nvim-based** Neovim configuration using `mini.deps` for plugin management. No lazy.nvim, no external plugin managers - just pure mini.nvim!

## Key Features

### 🎭 Profile System
Switch between different configurations instantly:
- **default** - Full mini.nvim setup
- **minimal** - Core editing only
- **full** - Everything + LSP + Treesitter
- **lazy** - Pure Neovim
- **system** - C/C++/Rust/Go development
- **web** - JavaScript/TypeScript/Web development

### 📦 Plugin Management
- **mini.deps** - Built-in plugin manager from mini.nvim
- No external dependencies
- Automatic dependency resolution
- Local plugin support

### ⚡ Performance
- Fast startup times (10-150ms depending on profile)
- Low memory footprint
- Modular design

## Quick Start

```bash
# Clone and install
git clone https://github.com/yourusername/naranyala-agentic-nvim ~/.config/nvim
cd ~/.config/nvim
./install.sh

# Switch profile
./profile.sh switch system  # For C/Rust/Go
./profile.sh switch web     # For JS/TS/CSS
./profile.sh switch minimal # For quick edits
```

## Documentation Index

| # | Document | Description |
|---|----------|-------------|
| 01 | [Introduction](01-introduction.md) | Welcome & overview |
| 02 | [Installation](02-installation.md) | Install & setup guide |
| 03 | [Profiles](03-profiles.md) | Profile system guide |
| 04 | [Plugins](04-plugins.md) | All plugins documented |
| 05 | [Keybindings](05-keybindings.md) | Keyboard shortcuts |
| 06 | [mini.deps](06-mini-deps.md) | Plugin management |
| 07 | [Troubleshooting](07-troubleshooting.md) | Common issues |

## Project Structure

```
naranyala-agentic-nvim/
├── init.lua                    # Entry point
├── profile.sh                  # Profile switcher
├── install.sh                  # Installer
├── restore.sh                  # Restore script
├── README.md                   # Quick reference
├── docs/                       # Documentation (flat structure)
│   ├── 01-introduction.md
│   ├── 02-installation.md
│   ├── 03-profiles.md
│   ├── 04-plugins.md
│   ├── 05-keybindings.md
│   ├── 06-mini-deps.md
│   └── 07-troubleshooting.md
├── scripts/
│   └── profile-switcher.sh     # Profile CLI
└── lua/
    ├── config/                 # Base config
    ├── plugins/                # Plugin configs
    └── profiles/               # Profile configs
```

## Next Steps

1. **[Install](02-installation.md)** - Get started with installation
2. **[Choose a Profile](03-profiles.md)** - Pick your configuration
3. **[Learn Keybindings](05-keybindings.md)** - Master the shortcuts
4. **[Customize](03-profiles.md#creating-custom-profiles)** - Make it yours

## Resources

- [Neovim Documentation](https://neovim.io/doc/)
- [mini.nvim Documentation](https://github.com/echasnovski/mini.nvim)
- [mini.deps Documentation](https://github.com/echasnovski/mini.nvim/blob/main/readmes/mini-deps.md)
