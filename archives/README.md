# 🌟 Pure mini.nvim Configuration

A **100% mini.nvim-based** Neovim configuration using `mini.deps` for plugin management. No lazy.nvim, no external plugin managers - just pure mini.nvim!

## ✨ Quick Start

### Option 1: Automated Setup (Recommended)

```bash
git clone https://github.com/yourusername/naranyala-agentic-nvim ~/.config/nvim
cd ~/.config/nvim
./setup.sh
```

The setup wizard will:
- ✅ Backup your existing config
- ✅ Create symlink
- ✅ Install all plugins
- ✅ Install language servers (optional)
- ✅ Install Treesitter parsers (optional)
- ✅ Configure default profile

### Option 2: Manual Installation

```bash
# Clone repository
git clone https://github.com/yourusername/naranyala-agentic-nvim ~/.config/nvim
cd ~/.config/nvim

# Install plugins
./install-plugins.sh all

# Install language servers
nvim -c ":MasonInstall clangd rust-analyzer tsserver angularls" -c ":qa"

# Install Treesitter parsers
nvim -c ":TSInstall all" -c ":qa"

# Start Neovim
nvim
```

## 📚 Documentation

Complete documentation in the [`docs/`](docs/) directory:

| # | Document | Description |
|---|----------|-------------|
| 01 | [Introduction](docs/01-introduction.md) | Welcome & overview |
| 02 | [Installation](docs/02-installation.md) | Install & setup guide |
| 03 | [Profiles](docs/03-profiles.md) | Profile system guide |
| 04 | [Plugins](docs/04-plugins.md) | All plugins documented |
| 05 | [Keybindings](docs/05-keybindings.md) | Keyboard shortcuts |
| 06 | [mini.deps](docs/06-mini-deps.md) | Plugin management |
| 07 | [Troubleshooting](docs/07-troubleshooting.md) | Common issues |

---

## 🎭 Available Profiles

| Profile | Description | Best For |
|---------|-------------|----------|
| **[default](docs/03-profiles.md#default)** | Full mini.nvim setup | Daily driving |
| **[minimal](docs/03-profiles.md#minimal)** | Core editing only | Quick edits, servers |
| **[full](docs/03-profiles.md#full)** | Everything + LSP | Full development |
| **[lazy](docs/03-profiles.md#lazy)** | Pure Neovim | Ultra-fast startup |
| **[system](docs/03-profiles.md#system)** | C/C++/Rust/Go | Systems programming |
| **[web](docs/03-profiles.md#web)** | JS/TS/CSS/HTML | Web development |

---

## ⚡ Features

### Plugin Management
- ✅ **mini.deps** - Built-in plugin manager
- ✅ No external dependencies
- ✅ Automatic dependency resolution
- ✅ Local plugin support

### Profile System
- ✅ Switch configurations instantly
- ✅ Profile-specific plugins
- ✅ Environment variable support
- ✅ Fuzzy search picker (`<leader>pp`)

### mini.nvim Modules (25+)
- ✅ **mini.ai** - Text objects
- ✅ **mini.comment** - Toggle comments
- ✅ **mini.surround** - Surround operations
- ✅ **mini.pick** - Fuzzy finder
- ✅ **mini.diff** - Git diff
- ✅ **mini.statusline** - Status line
- ✅ **mini.hues** - Colorschemes
- ✅ **mini.indentscope** - Indent guides
- ✅ And 17+ more!

> **Note**: mini.files is **NOT** included. We use **oil.nvim** for file exploration.

### Development Features (Full/System/Web)
- ✅ **LSP** - Language server support
- ✅ **Treesitter** - Syntax highlighting
- ✅ **nvim-cmp** - Autocompletion (web)
- ✅ **Git integration** - Gitsigns, blame
- ✅ **Which-key** - Keybinding hints

---

## 🚀 Installation

### Prerequisites
- Neovim 0.10+
- Git
- Nerd Font (recommended)

### Quick Install

```bash
cd /path/to/naranyala-agentic-nvim
./install.sh
```

The installer will:
1. Backup your current config
2. Create symlink to new config
3. Install mini.nvim automatically

**[See full installation guide →](docs/02-installation.md)**

---

## 🎯 Profile Management

### Command Line

```bash
# List profiles
./profile.sh list

# Switch profile
./profile.sh switch system

# Create custom profile
./profile.sh create my-dev
```

### In Neovim

```lua
-- Open profile picker (fuzzy search)
<leader>pp

-- Show current profile
<leader>pc

-- Or use command
:ProfilePicker
```

**[See profiles documentation →](docs/03-profiles.md)**

---

## ⌨️ Key Bindings

### Leader Key
- Normal mode: `<Space>`
- Visual mode: `\`

### Essential Keys

| Key | Action |
|-----|--------|
| `<leader>e` | Open file explorer |
| `<leader>f` | Find files |
| `<leader>g` | Grep search |
| `<leader>pp` | Profile picker |
| `gcc` | Toggle comment |
| `gsa` | Add surround |
| `[d` / `]d` | Previous/Next diagnostic |
| `gd` | Go to definition |

**[See all keybindings →](docs/05-keybindings.md)**

---

## 📦 Plugin Management

### Using mini.deps

```lua
-- Add plugin
:lua MiniDeps.add({ source = "author/plugin.nvim" })

-- Update all
:lua MiniDeps.update()

-- Sync plugins
:lua MiniDeps.sync()

-- List installed
:lua MiniDeps.summary()
```

**[See mini.deps guide →](docs/06-mini-deps.md)**

---

## 🎨 Colorschemes

Built-in via `mini.hues`:

```vim
:colorscheme minicyan      " Default
:colorscheme miniwinter    " Winter theme
:colorscheme minispring    " Spring theme
:colorscheme minisummer    " Summer theme
:colorscheme miniautumn    " Autumn theme
```

---

## 🐛 Troubleshooting

### Common Issues

**mini.nvim not installing:**
```bash
git clone --filter=blob:none --branch stable \
  https://github.com/echasnovski/mini.nvim \
  ~/.local/share/nvim/site/pack/deps/start/mini.nvim
```

**Plugins not loading:**
```lua
:lua MiniDeps.sync()
:checkhealth
```

**Profile not loading:**
```bash
./profile.sh current
./profile.sh switch default
```

**[See troubleshooting guide →](docs/07-troubleshooting.md)**

---

## 📁 Project Structure

```
naranyala-agentic-nvim/
├── init.lua                    # Entry point
├── profile.sh                  # Profile switcher
├── install.sh                  # Installer
├── restore.sh                  # Restore script
├── README.md                   # This file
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
    │   ├── loader.lua          # Profile loader
    │   ├── options.lua         # Options
    │   ├── keymaps.lua         # Keymaps
    │   └── autocmds.lua        # Autocmds
    ├── plugins/                # Plugin configs
    │   ├── mini-*.lua          # mini.nvim modules
    │   ├── lsp.lua             # LSP config
    │   ├── treesitter.lua      # Treesitter
    │   └── local/              # Local plugins
    └── profiles/               # Profile configs
        ├── default/
        ├── minimal/
        ├── full/
        ├── lazy/
        ├── system/
        └── web/
```

---

## 🔧 Customization

### Create Custom Profile

```bash
./profile.sh create my-dev
```

Edit `lua/profiles/my-dev/init.lua`:

```lua
require("config.options")
require("config.keymaps")
require("config.autocmds")

MiniDeps = require("mini.deps")
MiniDeps.setup({
  packages = {
    { source = "echasnovski/mini.nvim" },
    -- Your plugins
  },
})

-- Configure modules
require("mini.icons").setup()
```

**[See profiles guide →](docs/03-profiles.md#creating-custom-profiles)**

---

## 📊 Profile Comparison

| Feature | default | minimal | full | lazy | system | web |
|---------|---------|---------|------|------|--------|-----|
| mini.nvim core | ✓ | ✓ | ✓ | ✗ | ✓ | ✓ |
| LSP | ✗ | ✗ | ✓ | ✗ | ✓ | ✓ |
| Treesitter | ✗ | ✗ | ✓ | ✗ | ✓ | ✓ |
| Completion | ✗ | ✗ | ✓ | ✗ | ✗ | ✓ |
| Startup | ~50ms | ~30ms | ~150ms | ~10ms | ~100ms | ~100ms |

---

## 🎓 Learning Resources

- **[Neovim Documentation](https://neovim.io/doc/)**
- **[mini.nvim Documentation](https://github.com/echasnovski/mini.nvim)**
- **[mini.deps Documentation](https://github.com/echasnovski/mini.nvim/blob/main/readmes/mini-deps.md)**
- **[Treesitter Documentation](https://tree-sitter.github.io/tree-sitter/)**

---

## 📄 License

MIT License - Feel free to use and modify as you wish!

---

## 📬 Support

- **[Installation Issues](docs/02-installation.md#troubleshooting)**
- **[Configuration Help](docs/03-profiles.md)**
- **[Bug Reports](docs/07-troubleshooting.md)**
- **[Feature Requests](docs/04-plugins.md)**
