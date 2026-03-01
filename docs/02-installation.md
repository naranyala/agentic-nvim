# 02 - Installation

Complete guide to installing the mini.nvim configuration.

## Prerequisites

### Required Software

| Software | Version | Purpose |
|----------|---------|---------|
| [Neovim](https://neovim.io/) | 0.10+ | Editor |
| [Git](https://git-scm.com/) | Latest | Version control |
| [Nerd Font](https://www.nerdfonts.com/) | Any | Icons (recommended) |

### Install Neovim

**Linux (AppImage)**:
```bash
wget https://github.com/neovim/neovim/releases/latest/download/nvim.appimage
chmod +x nvim.appimage
sudo mv nvim.appimage /usr/local/bin/nvim
```

**Linux (Package Manager)**:
```bash
# Ubuntu/Debian
sudo add-apt-repository ppa:neovim-ppa/stable
sudo apt update
sudo apt install neovim

# Arch Linux
sudo pacman -S neovim

# Fedora
sudo dnf install neovim
```

**macOS**:
```bash
brew install neovim
```

**Windows**:
```powershell
winget install Neovim.Neovim
```

### Install Git

**Linux**: `sudo apt install git`  
**macOS**: `xcode-select --install`  
**Windows**: `winget install Git.Git`

### Install Nerd Font

1. Download from [nerdfonts.com](https://www.nerdfonts.com/)
2. Install the font
3. Configure terminal to use it

**Popular choices**: JetBrains Mono, Fira Code, Hack

---

## Quick Install

```bash
# Clone repository
git clone https://github.com/yourusername/naranyala-agentic-nvim ~/.config/nvim

# Run installer
cd ~/.config/nvim
./install.sh
```

### What the Installer Does

1. Checks prerequisites
2. Backs up current config to `~/.config/nvim-backup-YYYYMMDD-HHMMSS`
3. Creates symlink to new config
4. Optionally installs plugins

---

## Manual Install

### Step 1: Backup

```bash
mv ~/.config/nvim ~/.config/nvim.backup.$(date +%Y%m%d)
```

### Step 2: Clone

```bash
git clone https://github.com/yourusername/naranyala-agentic-nvim ~/.config/nvim
```

### Step 3: Start Neovim

```bash
nvim
```

mini.nvim installs automatically on first launch.

---

## Windows Installation

### PowerShell

```powershell
# Backup
if (Test-Path $env:LOCALAPPDATA\nvim) {
    Move-Item $env:LOCALAPPDATA\nvim $env:LOCALAPPDATA\nvim.backup.$(Get-Date -Format "yyyyMMdd")
}

# Clone
git clone https://github.com/yourusername/naranyala-agentic-nvim $env:LOCALAPPDATA\nvim

# Start
nvim
```

### Windows Notes

- Config: `%LOCALAPPDATA%\nvim`
- Data: `%LOCALAPPDATA%\nvim-data`
- Enable long paths: `git config --system core.longpaths true`

---

## Post-Installation

### Verify Installation

```bash
nvim
```

Check mini.nvim loaded:
```lua
:lua print(vim.inspect(require("mini.nvim")))
```

### Choose Profile

```bash
./profile.sh list
./profile.sh switch default
```

### Install Language Servers

```lua
:Mason
```

---

## Updating

### Update Configuration

```bash
cd ~/.config/nvim
git pull origin main
```

### Update Plugins

```lua
:lua MiniDeps.update()
```

### Update mini.nvim

```lua
:lua MiniDeps.update("echasnovski/mini.nvim")
```

---

## Uninstalling

### Remove Everything

```bash
rm -rf ~/.config/nvim
rm -rf ~/.local/share/nvim
rm -rf ~/.local/state/nvim
rm -rf ~/.cache/nvim
```

### Restore Previous Config

```bash
# List backups
ls ~/.config/nvim-backup-*

# Restore
rm -rf ~/.config/nvim
cp -r ~/.config/nvim-backup-YYYYMMDD-HHMMSS/nvim ~/.config/nvim

# Or use restore script
./restore.sh
```

---

## Troubleshooting

### mini.nvim Not Installing

```bash
git clone --filter=blob:none --branch stable \
  https://github.com/echasnovski/mini.nvim \
  ~/.local/share/nvim/site/pack/deps/start/mini.nvim
```

### Permission Errors

```bash
sudo chown -R $USER:$USER ~/.config/nvim
sudo chown -R $USER:$USER ~/.local/share/nvim
```

### Symlink Issues

```bash
rm ~/.config/nvim
./install.sh
```

---

## Next Steps

- **[03 - Profiles](03-profiles.md)** - Choose your configuration
- **[05 - Keybindings](05-keybindings.md)** - Learn shortcuts
- **[07 - Troubleshooting](07-troubleshooting.md)** - Common issues
