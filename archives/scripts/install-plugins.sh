#!/usr/bin/env bash
# =============================================================================
# Plugin Installation Script - Fixed Version
# =============================================================================

set -euo pipefail

PACK_PATH="${HOME}/.local/share/nvim/site/pack/deps/start"

# All required plugins
declare -A PLUGINS=(
  ["mini.nvim"]="https://github.com/echasnovski/mini.nvim"
  ["nvim-treesitter"]="https://github.com/nvim-treesitter/nvim-treesitter"
  ["nvim-treesitter-textobjects"]="https://github.com/nvim-treesitter/nvim-treesitter-textobjects"
  ["mason.nvim"]="https://github.com/williamboman/mason.nvim"
  ["nvim-cmp"]="https://github.com/hrsh7th/nvim-cmp"
  ["cmp-nvim-lsp"]="https://github.com/hrsh7th/cmp-nvim-lsp"
  ["cmp-buffer"]="https://github.com/hrsh7th/cmp-buffer"
  ["cmp-path"]="https://github.com/hrsh7th/cmp-path"
  ["LuaSnip"]="https://github.com/L3MON4D3/LuaSnip"
  ["cmp_luasnip"]="https://github.com/saadparwaiz1/cmp_luasnip"
  ["friendly-snippets"]="https://github.com/rafamadriz/friendly-snippets"
  ["gitsigns.nvim"]="https://github.com/lewis6991/gitsigns.nvim"
  ["oil.nvim"]="https://github.com/stevearc/oil.nvim"
  ["which-key.nvim"]="https://github.com/folke/which-key.nvim"
  ["nvim-dap"]="https://github.com/mfussenegger/nvim-dap"
  ["nvim-dap-ui"]="https://github.com/rcarriga/nvim-dap-ui"
  ["nvim-dap-virtual-text"]="https://github.com/theHamsta/nvim-dap-virtual-text"
  ["trouble.nvim"]="https://github.com/folke/trouble.nvim"
  ["nvim-web-devicons"]="https://github.com/nvim-tree/nvim-web-devicons"
  ["package-info.nvim"]="https://github.com/vuki656/package-info.nvim"
  ["nui.nvim"]="https://github.com/MunifTanjim/nui.nvim"
  ["nvim-colorizer.lua"]="https://github.com/NvChad/nvim-colorizer.lua"
)

echo "Installing plugins..."
echo ""

mkdir -p "$PACK_PATH"

for name in "${!PLUGINS[@]}"; do
  repo="${PLUGINS[$name]}"
  target="${PACK_PATH}/${name}"
  
  if [[ -d "$target" ]]; then
    echo "✓ $name (already installed)"
  else
    echo "Installing $name..."
    if git clone --depth 1 "$repo" "$target" 2>/dev/null; then
      echo "✓ $name installed"
    else
      echo "✗ Failed to install $name"
    fi
  fi
done

echo ""
echo "================================================================="
echo "Plugin installation complete!"
echo "================================================================="
echo ""
echo "Next: Run 'nvim' and install language servers with :Mason"
echo ""
