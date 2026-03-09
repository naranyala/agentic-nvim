#!/usr/bin/env bash
# =============================================================================
# Quick Install - Non-interactive Installer
# =============================================================================
# For automated/CI installation
# =============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NVIM_CONFIG_DIR="${HOME}/.config/nvim"

echo "=== Quick Install ==="
echo ""

# Backup if exists
if [[ -e "$NVIM_CONFIG_DIR" ]]; then
  BACKUP_DIR="${HOME}/.config/nvim-backup-$(date +%Y%m%d-%H%M%S)"
  echo "[1/3] Backing up to ${BACKUP_DIR}..."
  mkdir -p "$BACKUP_DIR"
  mv "$NVIM_CONFIG_DIR" "$BACKUP_DIR"
fi

# Create symlink
echo "[2/3] Creating symlink..."
mkdir -p "$(dirname "$NVIM_CONFIG_DIR")"
ln -s "$SCRIPT_DIR" "$NVIM_CONFIG_DIR"

# Install plugins
echo "[3/3] Installing plugins..."
nvim --headless "+Lazy! sync" +qa 2>/dev/null || echo "Plugins will install on first nvim launch"

echo ""
echo "✅ Installation complete!"
echo ""
echo "Run 'nvim' to start"
echo "Profiles: system (default), web (NVIM_PROFILE=web)"
