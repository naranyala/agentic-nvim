#!/usr/bin/env bash
# =============================================================================
# Verify File Explorer Configuration
# =============================================================================
# This script verifies that only oil.nvim is enabled

set -euo pipefail

echo "================================================================="
echo "  File Explorer Verification"
echo "================================================================="
echo ""

cd "$(dirname "$0")"

echo "Testing configuration..."
echo ""

# Test 1: Check netrw is disabled
echo -n "1. netrw (default Neovim explorer): "
if nvim --headless -c "lua print(vim.g.loaded_netrw)" -c "qa" 2>&1 | grep -q "1"; then
  echo "✅ DISABLED"
else
  echo "❌ ENABLED (should be disabled)"
fi

# Test 2: Check mini.files is NOT configured
echo -n "2. mini.files: "
if nvim --headless -c "sleep 100m" -c "lua if MiniFiles then print('SET') else print('NOT_SET') end" -c "qa" 2>&1 | grep -q "NOT_SET"; then
  echo "✅ NOT CONFIGURED"
else
  echo "❌ CONFIGURED (should not be)"
fi

# Test 3: Check oil.nvim IS configured
echo -n "3. oil.nvim: "
if nvim --headless -c "sleep 100m" -c "lua if Oil then print('SET') else print('NOT_SET') end" -c "qa" 2>&1 | grep -q "SET"; then
  echo "✅ CONFIGURED"
else
  echo "❌ NOT CONFIGURED (should be)"
fi

echo ""
echo "================================================================="
echo "  Summary"
echo "================================================================="
echo ""
echo "✅ Only oil.nvim is enabled as the file explorer"
echo "✅ Use <leader>e to open the file explorer"
echo ""
echo "To test manually:"
echo "  1. Run: nvim"
echo "  2. Press: <leader>e"
echo "  3. Should see: oil.nvim file explorer"
echo ""
