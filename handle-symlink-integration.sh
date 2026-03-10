#!/usr/bin/env bash
# =============================================================================
# Neovim Symlink Integration Script
# =============================================================================
# Backs up existing Neovim config and creates symlinks to this project
# =============================================================================

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="${HOME}/.config/nvim-backups/nvim-backup-$(date +%Y%m%d-%H%M%S)"
NEOVIM_CONFIG_DIR="${HOME}/.config/nvim"

# =============================================================================
# Helper Functions
# =============================================================================

log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

confirm() {
    local prompt="$1"
    local response
    read -p "$prompt (y/n) " response
    [[ "$response" =~ ^[Yy]$ ]]
}

# =============================================================================
# Main Functions
# =============================================================================

check_prerequisites() {
    log_info "Checking prerequisites..."
    
    if ! command -v git &> /dev/null; then
        log_error "Git is not installed. Please install git first."
        exit 1
    fi
    
    if [[ ! -d "$PROJECT_DIR" ]]; then
        log_error "Project directory not found: $PROJECT_DIR"
        exit 1
    fi
    
    log_success "Prerequisites check passed"
}

backup_existing_config() {
    if [[ ! -d "$NEOVIM_CONFIG_DIR" ]] && [[ ! -L "$NEOVIM_CONFIG_DIR" ]]; then
        log_info "No existing Neovim config found. Skipping backup."
        return 0
    fi
    
    log_info "Found existing Neovim config at: $NEOVIM_CONFIG_DIR"
    
    # Create backup directory
    mkdir -p "$BACKUP_DIR"
    log_info "Creating backup at: $BACKUP_DIR"
    
    # Backup the config
    if [[ -L "$NEOVIM_CONFIG_DIR" ]]; then
        # It's a symlink, just copy the link info
        readlink "$NEOVIM_CONFIG_DIR" > "$BACKUP_DIR/symlink-target.txt"
        log_info "Backed up symlink target info"
    else
        # It's a directory or file, copy it
        cp -r "$NEOVIM_CONFIG_DIR" "$BACKUP_DIR/"
        log_info "Backed up existing config"
    fi
    
    # Also backup Neovim data (plugins, lazy.nvim cache, etc.)
    local data_dirs=(
        "${HOME}/.local/share/nvim"
        "${HOME}/.local/state/nvim"
        "${HOME}/.cache/nvim"
    )
    
    for dir in "${data_dirs[@]}"; do
        if [[ -d "$dir" ]]; then
            local dir_name=$(basename "$dir")
            cp -r "$dir" "$BACKUP_DIR/${dir_name}-backup" 2>/dev/null || true
            log_info "Backed up $dir_name"
        fi
    done
    
    log_success "Backup completed at: $BACKUP_DIR"
}

remove_existing_config() {
    if [[ -L "$NEOVIM_CONFIG_DIR" ]]; then
        log_info "Removing existing symlink..."
        rm "$NEOVIM_CONFIG_DIR"
    elif [[ -d "$NEOVIM_CONFIG_DIR" ]]; then
        log_warning "Existing config directory found at: $NEOVIM_CONFIG_DIR"
        if confirm "Do you want to remove it and replace with symlink?"; then
            rm -rf "$NEOVIM_CONFIG_DIR"
            log_info "Removed existing config directory"
        else
            log_error "Cannot proceed without removing existing config. Exiting."
            exit 1
        fi
    fi
}

create_symlink() {
    local source="$1"
    local target="$2"
    
    log_info "Creating symlink: $target -> $source"
    
    # Create parent directory if it doesn't exist
    mkdir -p "$(dirname "$target")"
    
    # Create the symlink
    ln -s "$source" "$target"
    
    log_success "Symlink created successfully"
}

setup_neovim_symlink() {
    log_info "Setting up Neovim symlink..."

    # Check if user wants to use a specific config from options/
    if [[ -d "$PROJECT_DIR/options" ]]; then
        log_info "Available single-file configs:"
        echo ""
        local i=1
        local configs=()
        for config in "$PROJECT_DIR/options"/*.lua; do
            if [[ -f "$config" ]]; then
                local name=$(basename "$config" .lua)
                configs+=("$name")
                echo "  $i) $name"
                ((i++))
            fi
        done
        echo ""
        
        echo "  p) Use config picker (init.lua) - switch via NVIM_CONFIG env var"
        echo ""
        
        read -p "Select a config to use (or 'n' for full project): " choice
        
        if [[ "$choice" == "p" ]]; then
            log_info "Using config picker (init.lua)"
            rm -rf "$NEOVIM_CONFIG_DIR" 2>/dev/null || true
            ln -s "$PROJECT_DIR/init.lua" "$NEOVIM_CONFIG_DIR"
            log_success "Config picker enabled. Set NVIM_CONFIG to switch configs."
            echo "  Example: NVIM_CONFIG=ide nvim"
            return 0
        elif [[ "$choice" =~ ^[0-9]+$ ]] && [[ $choice -ge 1 ]] && [[ $choice -lt $i ]]; then
            local selected="${configs[$((choice-1))]}"
            log_info "Selected config: $selected.lua (direct symlink)"
            
            # Create symlink directly to the config file
            rm -rf "$NEOVIM_CONFIG_DIR" 2>/dev/null || true
            mkdir -p "$NEOVIM_CONFIG_DIR"
            ln -s "$PROJECT_DIR/options/${selected}.lua" "$NEOVIM_CONFIG_DIR/init.lua"
            
            # Also copy lazy-lock.json if it exists in project root
            if [[ -f "$PROJECT_DIR/lazy-lock.json" ]]; then
                cp "$PROJECT_DIR/lazy-lock.json" "$NEOVIM_CONFIG_DIR/"
            fi
            
            log_success "Neovim configured with: $selected.lua"
            return 0
        elif [[ "$choice" == "n" ]]; then
            log_info "Using full project directory"
        else
            log_warning "Invalid selection. Using full project directory."
        fi
    fi

    # Default: symlink entire project directory
    create_symlink "$config_to_use" "$NEOVIM_CONFIG_DIR"
}

verify_setup() {
    log_info "Verifying setup..."
    
    if [[ -L "$NEOVIM_CONFIG_DIR" ]] || [[ -f "$NEOVIM_CONFIG_DIR/init.lua" ]]; then
        log_success "Neovim config symlink verified"
        
        # Show what it points to
        if [[ -L "$NEOVIM_CONFIG_DIR" ]]; then
            echo "  Points to: $(readlink "$NEOVIM_CONFIG_DIR")"
        elif [[ -f "$NEOVIM_CONFIG_DIR/init.lua" ]]; then
            echo "  init.lua points to: $(readlink "$NEOVIM_CONFIG_DIR/init.lua")"
        fi
    else
        log_error "Setup verification failed"
        return 1
    fi
    
    # Check if lazy.nvim will be available
    if [[ -f "$NEOVIM_CONFIG_DIR/init.lua" ]] || [[ -f "$NEOVIM_CONFIG_DIR/lua/config/init.lua" ]]; then
        log_success "Init file found - Neovim should load correctly"
    fi
    
    return 0
}

show_usage() {
    cat << EOF
Neovim Symlink Integration Script

Usage: $0 [OPTIONS]

Options:
    -b, --backup-only     Only backup existing config, don't create symlinks
    -r, --restore         Restore from backup (requires --backup-dir)
    -d, --backup-dir DIR  Specify backup directory for restore
    -f, --force           Skip confirmation prompts
    -h, --help            Show this help message

Examples:
    $0                        # Full setup with backup
    $0 --backup-only          # Just backup
    $0 --restore --backup-dir ~/.config/nvim-backups/nvim-backup-20240101-120000

EOF
}

restore_from_backup() {
    local backup_dir="$1"
    
    if [[ ! -d "$backup_dir" ]]; then
        log_error "Backup directory not found: $backup_dir"
        exit 1
    fi
    
    log_info "Restoring from backup: $backup_dir"
    
    # Remove current symlink if exists
    if [[ -L "$NEOVIM_CONFIG_DIR" ]]; then
        rm "$NEOVIM_CONFIG_DIR"
    elif [[ -d "$NEOVIM_CONFIG_DIR" ]]; then
        rm -rf "$NEOVIM_CONFIG_DIR"
    fi
    
    # Restore config
    if [[ -d "$backup_dir/nvim" ]]; then
        cp -r "$backup_dir/nvim" "$NEOVIM_CONFIG_DIR"
        log_success "Restored Neovim config"
    elif [[ -f "$backup_dir/symlink-target.txt" ]]; then
        local target=$(cat "$backup_dir/symlink-target.txt")
        ln -s "$target" "$NEOVIM_CONFIG_DIR"
        log_success "Restored symlink to: $target"
    fi
    
    # Restore data directories
    local data_dirs=(
        "${HOME}/.local/share/nvim"
        "${HOME}/.local/state/nvim"
        "${HOME}/.cache/nvim"
    )
    
    for dir in "${data_dirs[@]}"; do
        local dir_name=$(basename "$dir")
        local backup_path="$backup_dir/${dir_name}-backup"
        if [[ -d "$backup_path" ]]; then
            mkdir -p "$(dirname "$dir")"
            cp -r "$backup_path" "$dir"
            log_info "Restored $dir_name"
        fi
    done
    
    log_success "Restore completed"
}

# =============================================================================
# Main Script
# =============================================================================

main() {
    local backup_only=false
    local restore=false
    local backup_dir=""
    local force=false
    
    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            -b|--backup-only)
                backup_only=true
                shift
                ;;
            -r|--restore)
                restore=true
                shift
                ;;
            -d|--backup-dir)
                backup_dir="$2"
                shift 2
                ;;
            -f|--force)
                force=true
                shift
                ;;
            -h|--help)
                show_usage
                exit 0
                ;;
            *)
                log_error "Unknown option: $1"
                show_usage
                exit 1
                ;;
        esac
    done
    
    echo ""
    echo "=============================================="
    echo "  Neovim Symlink Integration"
    echo "=============================================="
    echo ""
    
    check_prerequisites
    
    if [[ "$restore" == true ]]; then
        if [[ -z "$backup_dir" ]]; then
            log_error "Restore requires --backup-dir"
            exit 1
        fi
        restore_from_backup "$backup_dir"
        exit 0
    fi
    
    backup_existing_config
    
    if [[ "$backup_only" == true ]]; then
        log_success "Backup completed. Exiting."
        exit 0
    fi
    
    if [[ "$force" != true ]]; then
        echo ""
        log_warning "This will replace your Neovim config with symlinks to this project."
        echo "  Project: $PROJECT_DIR"
        echo "  Backup:  $BACKUP_DIR"
        echo ""
        
        if ! confirm "Continue?"; then
            log_info "Aborted by user"
            exit 0
        fi
    fi
    
    remove_existing_config
    setup_neovim_symlink
    verify_setup
    
    echo ""
    echo "=============================================="
    echo "  Setup Complete!"
    echo "=============================================="
    echo ""
    log_info "To start Neovim: nvim"
    log_info "To restore backup: $0 --restore --backup-dir $BACKUP_DIR"
    echo ""
}

main "$@"
