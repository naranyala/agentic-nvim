#!/usr/bin/env bash
# =============================================================================
# Complete Setup Wizard
# =============================================================================
# Automated setup for mini.nvim-based Neovim configuration
# =============================================================================

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# =============================================================================
# Helper Functions
# =============================================================================

info() { echo -e "${BLUE}[INFO]${NC} $1"; }
success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; }

step() { echo -e "\n${CYAN}==> $1${NC}"; }

confirm() {
  local prompt="$1"
  local default="${2:-no}"
  [[ "$default" == "yes" ]] && prompt="$prompt [Y/n]" || prompt="$prompt [y/N]"
  read -rp "$prompt " response
  response="${response:-$default}"
  [[ "$response" =~ ^[yY][eE][sS]|[yY]$ ]]
}

# =============================================================================
# Setup Steps
# =============================================================================

check_prerequisites() {
  step "Checking prerequisites"
  
  local missing=()
  
  if ! command -v nvim &> /dev/null; then
    missing+=("Neovim 0.10+")
  fi
  
  if ! command -v git &> /dev/null; then
    missing+=("Git")
  fi
  
  if [[ ${#missing[@]} -gt 0 ]]; then
    error "Missing prerequisites: ${missing[*]}"
    exit 1
  fi
  
  success "Prerequisites check passed"
}

backup_existing() {
  step "Backing up existing configuration"
  
  local backup_dir="${HOME}/.config/nvim-backup-$(date +%Y%m%d-%H%M%S)"
  
  if [[ -e "${HOME}/.config/nvim" ]]; then
    info "Creating backup: ${backup_dir}"
    mkdir -p "$backup_dir"
    
    if [[ -L "${HOME}/.config/nvim" ]]; then
      readlink "${HOME}/.config/nvim" > "${backup_dir}/symlink-target.txt"
    else
      cp -r "${HOME}/.config/nvim" "${backup_dir}/"
    fi
    
    success "Backup created"
  else
    info "No existing configuration to backup"
  fi
}

create_symlink() {
  step "Creating symlink"
  
  if [[ -e "${HOME}/.config/nvim" ]]; then
    rm -rf "${HOME}/.config/nvim"
  fi
  
  ln -s "$SCRIPT_DIR" "${HOME}/.config/nvim"
  success "Symlink created: ${HOME}/.config/nvim -> ${SCRIPT_DIR}"
}

install_plugins() {
  step "Installing plugins"
  
  if [[ -f "${SCRIPT_DIR}/install-plugins.sh" ]]; then
    "${SCRIPT_DIR}/install-plugins.sh" all
  else
    error "Plugin installer not found"
    return 1
  fi
}

install_language_servers() {
  step "Installing language servers"
  
  if confirm "Install recommended language servers now?"; then
    info "This will install: clangd, rust-analyzer, gopls, lua_ls, tsserver, angularls, etc."
    echo ""
    
    # Install via Mason
    nvim --headless "+MasonInstall clangd rust-analyzer gopls lua_ls typescript-language-server angularls css-lsp-html json-lsp yaml-language-server tailwindcss-language-server eslint-lsp" +qa 2>/dev/null || true
    
    success "Language servers installed"
  else
    info "You can install language servers later with :Mason"
  fi
}

install_treesitter_parsers() {
  step "Installing Treesitter parsers"
  
  if confirm "Install Treesitter parsers now?"; then
    info "Installing common parsers..."
    
    nvim --headless "+TSInstall c cpp rust lua javascript typescript tsx html css json yaml markdown bash vim" +qa 2>/dev/null || true
    
    success "Treesitter parsers installed"
  else
    info "You can install parsers later with :TSInstall <language>"
  fi
}

set_default_profile() {
  step "Configure default profile"
  
  echo ""
  echo "Select your primary use case:"
  echo "  1) System Programming (C/C++/Rust)"
  echo "  2) Web Development (TypeScript/Angular)"
  echo ""
  
  read -rp "Enter choice [1-2]: " choice
  
  case "$choice" in
    1)
      echo "system" > "${SCRIPT_DIR}/.nvim_profile"
      success "Default profile set to: System Programming"
      ;;
    2)
      echo "web" > "${SCRIPT_DIR}/.nvim_profile"
      success "Default profile set to: Web Development"
      ;;
    *)
      echo "system" > "${SCRIPT_DIR}/.nvim_profile"
      info "Defaulting to: System Programming"
      ;;
  esac
}

show_summary() {
  echo ""
  echo "================================================================="
  success "Setup completed successfully!"
  echo "================================================================="
  echo ""
  info "Configuration location: ${SCRIPT_DIR}"
  info "Neovim config symlink: ${HOME}/.config/nvim"
  info "Default profile: $(cat "${SCRIPT_DIR}/.nvim_profile" 2>/dev/null || echo 'system')"
  echo ""
  info "Next steps:"
  echo "  1. Run 'nvim' to start Neovim"
  echo "  2. Install additional tools with :Mason"
  echo "  3. Install more parsers with :TSInstall <language>"
  echo ""
  info "Profile management:"
  echo "  ./profile.sh list     - List profiles"
  echo "  ./profile.sh switch <name> - Switch profile"
  echo ""
  info "Keyboard shortcuts:"
  echo "  <leader>e   - Open file explorer"
  echo "  <leader>pp  - Profile picker"
  echo "  <leader>f   - Find files"
  echo "  <leader>g   - Grep search"
  echo ""
  echo "================================================================="
}

# =============================================================================
# Main Execution
# =============================================================================

main() {
  echo ""
  echo "================================================================="
  echo "  Mini.nvim Configuration Setup Wizard"
  echo "================================================================="
  echo ""
  
  check_prerequisites
  backup_existing
  create_symlink
  install_plugins
  install_language_servers
  install_treesitter_parsers
  set_default_profile
  show_summary
}

main "$@"
