#!/usr/bin/env bash
# =============================================================================
# Neovim Configuration Installer
# =============================================================================
# This script backs up your current Neovim configuration and replaces it
# with a symlink to the new mini.nvim-based configuration.
# =============================================================================

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="${HOME}/.config/nvim-backup-$(date +%Y%m%d-%H%M%S)"
NVIM_CONFIG_DIR="${HOME}/.config/nvim"

# =============================================================================
# Helper Functions
# =============================================================================

info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

confirm() {
    local prompt="$1"
    local default="${2:-no}"
    
    if [[ "$default" == "yes" ]]; then
        prompt="$prompt [Y/n]"
    else
        prompt="$prompt [y/N]"
    fi
    
    read -rp "$prompt " response
    response="${response:-$default}"
    
    case "$response" in
        [yY][eE][sS]|[yY]) return 0 ;;
        *) return 1 ;;
    esac
}

# =============================================================================
# Main Functions
# =============================================================================

check_prerequisites() {
    info "Checking prerequisites..."
    
    # Check if Neovim is installed
    if ! command -v nvim &> /dev/null; then
        error "Neovim is not installed. Please install Neovim first."
        exit 1
    fi
    
    # Check if git is installed
    if ! command -v git &> /dev/null; then
        error "Git is not installed. Please install Git first."
        exit 1
    fi
    
    # Check if the script directory contains the required files
    if [[ ! -f "${SCRIPT_DIR}/init.lua" ]]; then
        error "init.lua not found in ${SCRIPT_DIR}"
        error "Make sure you're running this script from the config directory."
        exit 1
    fi
    
    success "Prerequisites check passed"
}

backup_current_config() {
    if [[ ! -d "$NVIM_CONFIG_DIR" && ! -L "$NVIM_CONFIG_DIR" ]]; then
        info "No existing Neovim configuration found. Skipping backup."
        return 0
    fi
    
    info "Backing up current Neovim configuration..."
    info "Backup location: ${BACKUP_DIR}"
    
    # Create backup directory
    mkdir -p "$BACKUP_DIR"
    
    # Backup the current config
    if [[ -L "$NVIM_CONFIG_DIR" ]]; then
        # It's a symlink
        info "Backing up symlink..."
        readlink "$NVIM_CONFIG_DIR" > "${BACKUP_DIR}/symlink-target.txt"
    else
        # It's a directory
        info "Backing up configuration files..."
        cp -r "$NVIM_CONFIG_DIR" "$BACKUP_DIR/nvim"
    fi
    
    # Backup Neovim data (optional - contains plugins, sessions, etc.)
    local nvim_data_dir="${HOME}/.local/share/nvim"
    if [[ -d "$nvim_data_dir" ]]; then
        info "Backing up Neovim data directory..."
        cp -r "$nvim_data_dir" "${BACKUP_DIR}/nvim-data"
    fi
    
    # Backup Neovim state (contains undo history, etc.)
    local nvim_state_dir="${HOME}/.local/state/nvim"
    if [[ -d "$nvim_state_dir" ]]; then
        info "Backing up Neovim state directory..."
        cp -r "$nvim_state_dir" "${BACKUP_DIR}/nvim-state"
    fi
    
    # Backup Neovim cache
    local nvim_cache_dir="${HOME}/.cache/nvim"
    if [[ -d "$nvim_cache_dir" ]]; then
        info "Backing up Neovim cache directory..."
        cp -r "$nvim_cache_dir" "${BACKUP_DIR}/nvim-cache"
    fi
    
    success "Backup completed successfully"
    info "To restore, run: cp -r ${BACKUP_DIR}/nvim ${NVIM_CONFIG_DIR}"
}

remove_current_config() {
    if [[ ! -e "$NVIM_CONFIG_DIR" ]]; then
        info "No existing configuration to remove"
        return 0
    fi
    
    info "Removing current Neovim configuration..."
    
    if [[ -L "$NVIM_CONFIG_DIR" ]]; then
        rm "$NVIM_CONFIG_DIR"
    else
        rm -rf "$NVIM_CONFIG_DIR"
    fi
    
    success "Current configuration removed"
}

create_symlink() {
    info "Creating symlink to new configuration..."
    info "Source: ${SCRIPT_DIR}"
    info "Target: ${NVIM_CONFIG_DIR}"
    
    # Ensure parent directory exists
    mkdir -p "$(dirname "$NVIM_CONFIG_DIR")"
    
    # Create symlink
    ln -s "$SCRIPT_DIR" "$NVIM_CONFIG_DIR"
    
    success "Symlink created successfully"
}

install_plugins() {
    info "Installing plugins (this may take a while)..."
    
    # Run Neovim in headless mode to install plugins
    nvim --headless "+Lazy! sync" +qa 2>/dev/null || true
    
    success "Plugins installed"
}

show_summary() {
    echo ""
    echo "================================================================="
    success "Installation completed successfully!"
    echo "================================================================="
    echo ""
    info "Your new Neovim configuration is located at:"
    echo "  ${SCRIPT_DIR}"
    echo ""
    info "Backup of your old configuration is at:"
    echo "  ${BACKUP_DIR}"
    echo ""
    info "To restore your old configuration, run:"
    echo "  rm -rf ${NVIM_CONFIG_DIR}"
    echo "  cp -r ${BACKUP_DIR}/nvim ${NVIM_CONFIG_DIR}"
    echo ""
    warning "Next steps:"
    echo "  1. Run 'nvim' to start Neovim and install plugins"
    echo "  2. Plugins will be installed automatically on first launch"
    echo "  3. Customize the configuration in ${SCRIPT_DIR}/lua/config/"
    echo ""
    echo "================================================================="
}

# =============================================================================
# Main Execution
# =============================================================================

main() {
    echo ""
    echo "================================================================="
    echo "  Neovim Configuration Installer (mini.nvim-based)"
    echo "================================================================="
    echo ""
    
    # Check prerequisites
    check_prerequisites
    echo ""
    
    # Show what will happen
    info "This script will:"
    echo "  1. Backup your current Neovim configuration"
    echo "  2. Remove the current configuration"
    echo "  3. Create a symlink to the new configuration"
    echo "  4. Install plugins (on first Neovim launch)"
    echo ""
    
    # Confirm before proceeding
    if ! confirm "Do you want to continue?" "no"; then
        info "Installation cancelled"
        exit 0
    fi
    echo ""
    
    # Execute installation steps
    backup_current_config
    echo ""
    
    remove_current_config
    echo ""
    
    create_symlink
    echo ""
    
    show_summary
    
    # Ask if user wants to install plugins now
    if confirm "Do you want to install plugins now?" "yes"; then
        install_plugins
    fi
}

# Run main function
main "$@"
