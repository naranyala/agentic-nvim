#!/usr/bin/env bash
# =============================================================================
# Neovim Configuration Restore Script
# =============================================================================
# This script restores your previous Neovim configuration from a backup.
# =============================================================================

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
NVIM_CONFIG_DIR="${HOME}/.config/nvim"
BACKUP_BASE_DIR="${HOME}/.config"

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

# =============================================================================
# Main Functions
# =============================================================================

list_backups() {
    info "Available backups:"
    echo ""
    
    local backups=()
    while IFS= read -r -d '' dir; do
        backups+=("$dir")
    done < <(find "$BACKUP_BASE_DIR" -maxdepth 1 -type d -name "nvim-backup-*" -print0 | sort -z)
    
    if [[ ${#backups[@]} -eq 0 ]]; then
        warning "No backups found in ${BACKUP_BASE_DIR}"
        exit 1
    fi
    
    for i in "${!backups[@]}"; do
        echo "  $((i + 1)). ${backups[$i]}"
    done
    echo ""
}

select_backup() {
    local backups=()
    while IFS= read -r -d '' dir; do
        backups+=("$dir")
    done < <(find "$BACKUP_BASE_DIR" -maxdepth 1 -type d -name "nvim-backup-*" -print0 | sort -z)
    
    if [[ ${#backups[@]} -eq 0 ]]; then
        return 1
    fi
    
    # If only one backup, use it
    if [[ ${#backups[@]} -eq 1 ]]; then
        echo "${backups[0]}"
        return 0
    fi
    
    # List and ask user to select
    list_backups
    
    while true; do
        read -rp "Select backup number (or 'q' to quit): " choice
        
        if [[ "$choice" == "q" || "$choice" == "Q" ]]; then
            info "Restore cancelled"
            exit 0
        fi
        
        if [[ "$choice" =~ ^[0-9]+$ ]] && [[ "$choice" -ge 1 ]] && [[ "$choice" -le ${#backups[@]} ]]; then
            echo "${backups[$((choice - 1))]}"
            return 0
        fi
        
        warning "Invalid selection. Please try again."
    done
}

restore_from_backup() {
    local backup_dir="$1"
    
    info "Restoring from: ${backup_dir}"
    
    # Check if backup directory exists
    if [[ ! -d "$backup_dir" ]]; then
        error "Backup directory not found: ${backup_dir}"
        exit 1
    fi
    
    # Remove current config (symlink or directory)
    if [[ -e "$NVIM_CONFIG_DIR" ]]; then
        info "Removing current configuration..."
        if [[ -L "$NVIM_CONFIG_DIR" ]]; then
            rm "$NVIM_CONFIG_DIR"
        else
            rm -rf "$NVIM_CONFIG_DIR"
        fi
    fi
    
    # Restore configuration
    if [[ -d "${backup_dir}/nvim" ]]; then
        info "Restoring configuration files..."
        cp -r "${backup_dir}/nvim" "$NVIM_CONFIG_DIR"
        success "Configuration restored"
    elif [[ -f "${backup_dir}/symlink-target.txt" ]]; then
        info "Restoring symlink..."
        local target
        target=$(cat "${backup_dir}/symlink-target.txt")
        ln -s "$target" "$NVIM_CONFIG_DIR"
        success "Symlink restored"
    else
        warning "No configuration found in backup"
        return 1
    fi
    
    # Optionally restore data, state, and cache
    if confirm "Restore Neovim data (plugins, sessions)?"; then
        if [[ -d "${backup_dir}/nvim-data" ]]; then
            info "Restoring Neovim data..."
            rm -rf "${HOME}/.local/share/nvim"
            cp -r "${backup_dir}/nvim-data" "${HOME}/.local/share/nvim"
            success "Neovim data restored"
        fi
    fi
    
    if confirm "Restore Neovim state (undo history)?"; then
        if [[ -d "${backup_dir}/nvim-state" ]]; then
            info "Restoring Neovim state..."
            rm -rf "${HOME}/.local/state/nvim"
            cp -r "${backup_dir}/nvim-state" "${HOME}/.local/state/nvim"
            success "Neovim state restored"
        fi
    fi
    
    if confirm "Restore Neovim cache?"; then
        if [[ -d "${backup_dir}/nvim-cache" ]]; then
            info "Restoring Neovim cache..."
            rm -rf "${HOME}/.cache/nvim"
            cp -r "${backup_dir}/nvim-cache" "${HOME}/.cache/nvim"
            success "Neovim cache restored"
        fi
    fi
    
    return 0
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

show_summary() {
    echo ""
    echo "================================================================="
    success "Restore completed successfully!"
    echo "================================================================="
    echo ""
    info "Your previous Neovim configuration has been restored."
    echo ""
    info "Configuration location: ${NVIM_CONFIG_DIR}"
    echo ""
    warning "Next steps:"
    echo "  1. Run 'nvim' to verify everything works"
    echo "  2. If you restored plugins, they may need to be updated"
    echo ""
    echo "================================================================="
}

# =============================================================================
# Main Execution
# =============================================================================

main() {
    echo ""
    echo "================================================================="
    echo "  Neovim Configuration Restore"
    echo "================================================================="
    echo ""
    
    # Find and select backup
    local backup_dir
    backup_dir=$(select_backup)
    
    if [[ -z "$backup_dir" ]]; then
        error "No backup selected"
        exit 1
    fi
    
    echo ""
    info "Selected backup: ${backup_dir}"
    echo ""
    
    # Show what will be restored
    info "Contents of backup:"
    if [[ -d "${backup_dir}/nvim" ]]; then
        echo "  - Neovim configuration files"
    fi
    if [[ -f "${backup_dir}/symlink-target.txt" ]]; then
        echo "  - Symlink configuration"
    fi
    if [[ -d "${backup_dir}/nvim-data" ]]; then
        echo "  - Neovim data (plugins, sessions)"
    fi
    if [[ -d "${backup_dir}/nvim-state" ]]; then
        echo "  - Neovim state (undo history)"
    fi
    if [[ -d "${backup_dir}/nvim-cache" ]]; then
        echo "  - Neovim cache"
    fi
    echo ""
    
    # Confirm restore
    if ! confirm "Do you want to restore from this backup?" "no"; then
        info "Restore cancelled"
        exit 0
    fi
    echo ""
    
    # Perform restore
    restore_from_backup "$backup_dir"
    echo ""
    
    show_summary
}

# Run main function
main "$@"
