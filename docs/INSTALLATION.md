# Installation Guide

## Prerequisites

- **Neovim 0.9+** (check with `nvim --version`)
- **Git** (for lazy.nvim and plugin installation)
- **Zig 0.12+** (optional, for building CLI tools)
- **A Nerd Font** (optional, for icons in status line and file explorer)

---

## Option 1: Symlink Script (Recommended)

The included script handles backup and setup automatically.

```bash
# Navigate to project directory
cd ~/path/to/naravisuals-agentic-nvim

# Run the setup script
./handle-symlink-integration.sh
```

**What it does:**
1. Backs up existing `~/.config/nvim` to `~/.config/nvim-backups/`
2. Backs up Neovim data directories
3. Lets you pick a config profile
4. Creates symlink to the project

**To restore backup:**
```bash
./handle-symlink-integration.sh --restore --backup-dir ~/.config/nvim-backups/nvim-backup-TIMESTAMP
```

---

## Option 2: Manual Installation

### Step 1: Backup existing config
```bash
mv ~/.config/nvim ~/.config/nvim.backup
mv ~/.local/share/nvim ~/.local/share/nvim.backup
```

### Step 2: Clone repository
```bash
git clone https://github.com/yourusername/naravisuals-agentic-nvim ~/.config/nvim
```

### Step 3: Set environment variable
Add to `~/.bashrc` or `~/.zshrc`:
```bash
export NVIM_CONFIG=balanced
```

### Step 4: Start Neovim
```bash
nvim
```

Plugins will install automatically on first launch.

---

## Option 3: Direct Config File

If you want to use a specific config without symlinks:

```bash
# Copy config to your Neovim directory
# Use the profiles system instead
ln -s /path/to/naravisuals-agentic-nvim/options/plugins/profiles.lua ~/.config/nvim/init.lua
```

---

## Building Zig CLI Tools

For native CLI tool support, build the Zig tools:

```bash
# Install Zig first (https://ziglang.org/)

# Build all CLI tools
cd ~/path/to/naravisuals-agentic-nvim
zig build

# Install to PATH
cp zig-out/*/nvim-* ~/.local/bin/
```

---

## Plugin Installation

Plugins install automatically on first Neovim startup via lazy.nvim.

**Manual plugin install:**
```vim
:Lazy sync
```

**Check plugin status:**
```vim
:Lazy
```

---

## LSP Server Installation

LSP servers are managed by Mason.nvim.

**Install servers interactively:**
```vim
:Mason
```

**Or they install automatically when you open a file of that type.**

**Check LSP status:**
```vim
:LspInfo
```

---

## Font Setup (Optional)

For icons to display properly, install a Nerd Font:

### Linux
```bash
# Download from https://www.nerdfonts.com/font-downloads
# Extract to ~/.local/share/fonts
fc-cache -fv
```

### macOS
```bash
brew tap homebrew/cask-fonts
brew install --cask font-jetbrains-mono-nerd-font
```

Then set your terminal to use the Nerd Font.

---

## Verification

After installation, verify everything works:

```vim
" Check config loaded
:lua print(vim.env.NVIM_CONFIG)

" Check plugins installed
:Lazy

" Check LSP working
:LspInfo

" Check file explorer
<leader>e
```

---

## Troubleshooting

### Plugins not installing
```bash
# Delete lazy cache and restart
rm -rf ~/.local/share/nvim/lazy
nvim
```

### LSP not working
```vim
:Mason
" Install servers manually
```

### Config not loading
```bash
# Check which config is set
echo $NVIM_CONFIG

# Check init.lua exists
ls -la ~/.config/nvim/init.lua
```

### Slow startup
Try the `performance` or `minimal` config:
```bash
NVIM_CONFIG=performance nvim
```

### Zig CLI tools not found
```bash
# Rebuild CLI tools
zig build

# Add to PATH
export PATH="$HOME/.local/bin:$PATH"
```
