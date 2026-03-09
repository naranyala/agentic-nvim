#!/usr/bin/env bash
# =============================================================================
# Neovim Configuration Installer with Lazy.nvim
# =============================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NVIM_CONFIG="${HOME}/.config/nvim"
LAZY_PATH="${HOME}/.local/share/nvim/lazy/lazy.nvim"

echo "=========================================="
echo "  Installing Neovim + lazy.nvim"
echo "=========================================="
echo ""

# Check prerequisites
echo "[1/5] Checking prerequisites..."
if ! command -v nvim &> /dev/null; then
  echo "    ✗ Neovim not found. Install Neovim 0.10+ first."
  exit 1
fi

if ! command -v git &> /dev/null; then
  echo "    ✗ Git not found."
  exit 1
fi
echo "    ✓ Prerequisites OK"

# Backup existing config
echo ""
echo "[2/5] Backing up existing config..."
if [[ -e "$NVIM_CONFIG" ]]; then
  BACKUP="${HOME}/.config/nvim-backup-$(date +%Y%m%d-%H%M%S)"
  mv "$NVIM_CONFIG" "$BACKUP"
  echo "    ✓ Backed up to: $BACKUP"
else
  echo "    ✓ No existing config"
fi

# Create symlink
echo ""
echo "[3/5] Creating symlink..."
mkdir -p "$(dirname "$NVIM_CONFIG")"
ln -s "$SCRIPT_DIR" "$NVIM_CONFIG"
echo "    ✓ Symlink: $NVIM_CONFIG"

# Install lazy.nvim
echo ""
echo "[4/5] Installing lazy.nvim..."
if [[ -d "$LAZY_PATH" ]]; then
  echo "    ✓ lazy.nvim already installed"
else
  echo "    → Cloning lazy.nvim..."
  git clone --filter=blob:none \
    https://github.com/folke/lazy.nvim.git \
    "$LAZY_PATH"
  echo "    ✓ lazy.nvim installed"
fi

# Install plugins
echo ""
echo "[5/5] Installing plugins..."
echo "    → This may take a minute..."
nvim --headless \
  -c "lua print('Starting lazy.nvim...')" \
  -c "Lazy! sync" \
  -c "qa" 2>&1 | grep -E "(✓|✗|Installing|Cloning)" | head -20 || true

echo ""
echo "=========================================="
echo "  ✅ Installation Complete!"
echo "=========================================="
echo ""
echo "Run: nvim"
echo ""
echo "Profiles:"
echo "  - System: nvim"
echo "  - Web: NVIM_PROFILE=web nvim"
echo ""
echo "Key: <leader>L (Lazy), <leader>e (Explorer)"
echo "=========================================="
