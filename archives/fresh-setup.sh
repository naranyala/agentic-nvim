#!/usr/bin/env bash
# =============================================================================
# Fresh Setup Script - Complete Cleanup and Reinstall
# =============================================================================
# This script completely cleans all Neovim data and does a fresh install

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo ""
echo "================================================================="
echo "  Fresh Setup - Complete Cleanup and Reinstall"
echo "================================================================="
echo ""

# Step 1: Backup old config
echo -e "${BLUE}[1/5]${NC} Backing up old configuration..."
if [[ -e "${HOME}/.config/nvim" ]]; then
  BACKUP_DIR="${HOME}/.config/nvim-backup-$(date +%Y%m%d-%H%M%S)"
  mv "${HOME}/.config/nvim" "$BACKUP_DIR"
  echo -e "${GREEN}✓${NC} Backed up to: $BACKUP_DIR"
else
  echo -e "${YELLOW}⚠${NC} No existing config to backup"
fi

# Step 2: Clean Neovim data
echo -e "\n${BLUE}[2/5]${NC} Cleaning Neovim data..."
rm -rf ~/.local/share/nvim
rm -rf ~/.local/state/nvim
rm -rf ~/.cache/nvim
echo -e "${GREEN}✓${NC} Cleaned all Neovim data"

# Step 3: Create symlink
echo -e "\n${BLUE}[3/5]${NC} Creating symlink..."
mkdir -p ~/.config
ln -s "$(pwd)" ~/.config/nvim
echo -e "${GREEN}✓${NC} Symlink created: ~/.config/nvim -> $(pwd)"

# Step 4: Install plugins
echo -e "\n${BLUE}[4/5]${NC} Installing plugins..."
if [[ -f "./install-plugins.sh" ]]; then
  ./install-plugins.sh all
else
  echo -e "${RED}✗${NC} Plugin installer not found!"
  exit 1
fi

# Step 5: Verify installation
echo -e "\n${BLUE}[5/5]${NC} Verifying installation..."
echo ""

# Test 1: Check file explorers
echo -e "${BLUE}Testing file explorers:${NC}"
if nvim --headless -c "lua print(vim.g.loaded_netrw)" -c "qa" 2>&1 | grep -q "1"; then
  echo -e "  ${GREEN}✓${NC} netrw disabled"
else
  echo -e "  ${RED}✗${NC} netrw enabled"
fi

if nvim --headless -c "sleep 100m" -c "lua if MiniFiles then print('SET') else print('NOT') end" -c "qa" 2>&1 | grep -q "NOT"; then
  echo -e "  ${GREEN}✓${NC} mini.files NOT configured"
else
  echo -e "  ${RED}✗${NC} mini.files configured"
fi

if nvim --headless -c "sleep 100m" -c "lua if Oil then print('SET') else print('NOT') end" -c "qa" 2>&1 | grep -q "SET"; then
  echo -e "  ${GREEN}✓${NC} oil.nvim configured"
else
  echo -e "  ${RED}✗${NC} oil.nvim NOT configured"
fi

# Test 2: Check for lspconfig warnings
echo -e "\n${BLUE}Testing for lspconfig warnings:${NC}"
if nvim --headless -c "lua print('test')" -c "qa" 2>&1 | grep -q "deprecated.*lspconfig"; then
  echo -e "  ${RED}✗${NC} lspconfig deprecation warning found"
else
  echo -e "  ${GREEN}✓${NC} No lspconfig warnings"
fi

echo ""
echo "================================================================="
echo -e "${GREEN}  ✅ Fresh Setup Complete!${NC}"
echo "================================================================="
echo ""
echo "Next steps:"
echo "  1. Run: nvim"
echo "  2. Install language servers: :Mason"
echo "  3. Install parsers: :TSInstall all"
echo ""
echo "Profiles:"
echo "  - System (C/Rust): nvim"
echo "  - Web (TypeScript/Angular): NVIM_PROFILE=web nvim"
echo ""
echo "File explorer:"
echo "  - Press <leader>e to open oil.nvim"
echo ""
echo "================================================================="
echo ""
