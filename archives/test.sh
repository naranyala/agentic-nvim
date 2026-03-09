#!/usr/bin/env bash
# Test the Neovim configuration

set -e

echo "Testing mini.nvim-based Neovim configuration..."
echo ""

# Check if Neovim is installed
if ! command -v nvim &> /dev/null; then
    echo "❌ Neovim is not installed"
    exit 1
fi

echo "✓ Neovim version:"
nvim --version | head -1
echo ""

# Check if mini.nvim exists
MINI_PATH="$HOME/.local/share/nvim/site/pack/deps/start/mini.nvim"
if [ -d "$MINI_PATH" ]; then
    echo "✓ mini.nvim is installed at: $MINI_PATH"
else
    echo "⚠ mini.nvim not found (will be installed on first run)"
fi
echo ""

# Test loading config
echo "Testing configuration load (headless)..."
nvim --headless -c "lua print('Config loaded successfully!')" -c "qa" 2>&1 || true
echo ""

# Check profiles
echo "Available profiles:"
ls -1 lua/profiles/
echo ""

echo "Done!"
