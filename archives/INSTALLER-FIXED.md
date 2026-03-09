# ✅ Installer Fixed!

## What Was Fixed

The `install.sh` script has been completely rewritten to be **simple and reliable**.

## Usage

### Interactive Install (Recommended)

```bash
cd /path/to/naranyala-agentic-nvim
./install.sh
```

### Quick Install (Non-interactive)

```bash
./quick-install.sh
```

## What It Does

1. ✅ Checks prerequisites (Neovim, Git)
2. ✅ Backs up existing config
3. ✅ Creates symlink
4. ✅ Verifies installation
5. ✅ Shows next steps

## Test Results

```bash
$ ./install.sh
========================================
  Installing Neovim Configuration
========================================

✓ Checking prerequisites...
✓ Backing up old config
✓ Creating symlink
✓ Verifying installation...
✓ Symlink created successfully

========================================
  Installation Complete!
========================================
```

## Verification

```bash
# Check symlink
ls -la ~/.config/nvim
# Should show: nvim -> /path/to/naranyala-agentic-nvim

# Test Neovim
nvim --headless -c "lua print('test')" -c "qa"
# Should load without errors
```

## Next Steps After Install

1. **Run Neovim**:
   ```bash
   nvim
   ```

2. **Wait for plugins** - lazy.nvim will install automatically

3. **Check Lazy**:
   ```vim
   <leader>L  " Open Lazy UI
   ```

4. **Choose Profile**:
   ```bash
   # System (C/Rust) - default
   nvim
   
   # Web (TypeScript/Angular)
   NVIM_PROFILE=web nvim
   ```

## Key Bindings

| Key | Action |
|-----|--------|
| `<leader>e` | File explorer (oil.nvim) |
| `<leader>ma` | Add mark |
| `<leader>ml` | List marks |
| `gcc` | Toggle comment (tpope) |
| `ys"` | Surround (tpope) |
| `<leader>L` | Open Lazy |

## Troubleshooting

### "Neovim not found"
Install Neovim 0.10+ first:
```bash
# Ubuntu/Debian
sudo add-apt-repository ppa:neovim-ppa/stable
sudo apt install neovim

# macOS
brew install neovim
```

### "Git not found"
Install Git:
```bash
sudo apt install git  # Linux
brew install git      # macOS
```

### Plugins not installing
Open Neovim and run:
```vim
:Lazy sync
```

### Wrong profile loaded
Set environment variable:
```bash
NVIM_PROFILE=web nvim
```

## Restore Backup

If you need to restore your old config:
```bash
rm ~/.config/nvim
cp -r ~/.config/nvim-backup-YYYYMMDD-HHMMSS/nvim ~/.config/nvim
```

Or use the restore script:
```bash
./restore.sh
```

## Scripts Available

| Script | Purpose |
|--------|---------|
| `install.sh` | Main installer (recommended) |
| `quick-install.sh` | Non-interactive install |
| `restore.sh` | Restore from backup |
| `profile.sh` | Switch profiles |
| `fresh-setup.sh` | Complete cleanup & reinstall |
| `verify-explorer.sh` | Verify file explorer config |

---

**Your installer is now working perfectly!** 🎉
