#!/usr/bin/env bash
# =============================================================================
# Neovim Profile Switcher
# =============================================================================
# Switch between different Neovim configuration profiles
# =============================================================================

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${SCRIPT_DIR}"
PROFILE_FILE="${CONFIG_DIR}/.nvim_profile"
PROFILES_DIR="${CONFIG_DIR}/lua/profiles"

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

show_help() {
    cat << EOF
${CYAN}Neovim Profile Switcher${NC}

${YELLOW}Usage:${NC}
  $0 <command> [profile_name]

${YELLOW}Commands:${NC}
  list              List all available profiles
  current           Show current active profile
  switch <name>     Switch to a different profile
  create <name>     Create a new profile (copies from default)
  delete <name>     Delete a profile
  reload            Reload current profile (opens Neovim command)

${YELLOW}Examples:${NC}
  $0 list                    # List all profiles
  $0 current                 # Show current profile
  $0 switch minimal          # Switch to minimal profile
  $0 create my-custom        # Create new profile from default
  $0 delete my-custom        # Delete my-custom profile

${YELLOW}Available Profiles:${NC}
EOF

    list_profiles
}

# =============================================================================
# Profile Functions
# =============================================================================

list_profiles() {
    if [[ ! -d "$PROFILES_DIR" ]]; then
        error "Profiles directory not found: $PROFILES_DIR"
        exit 1
    fi

    local current_profile
    current_profile=$(get_current_profile)

    echo ""
    for dir in "$PROFILES_DIR"/*/; do
        if [[ -d "$dir" ]]; then
            local profile_name
            profile_name=$(basename "$dir")
            
            if [[ "$profile_name" == "$current_profile" ]]; then
                echo -e "  ${GREEN}● ${profile_name}${NC} ${CYAN}(current)${NC}"
            else
                echo -e "  ○ ${profile_name}"
            fi
        fi
    done
    echo ""
}

get_current_profile() {
    if [[ -f "$PROFILE_FILE" ]]; then
        cat "$PROFILE_FILE"
    else
        echo "default"
    fi
}

show_current_profile() {
    local current_profile
    current_profile=$(get_current_profile)
    
    echo ""
    info "Current profile: ${GREEN}${current_profile}${NC}"
    echo ""
    
    # Show profile info if exists
    local profile_init="${PROFILES_DIR}/${current_profile}/init.lua"
    if [[ -f "$profile_init" ]]; then
        info "Profile location: ${profile_init}"
        
        # Count lines
        local line_count
        line_count=$(wc -l < "$profile_init")
        info "Profile size: ${line_count} lines"
    else
        warning "Profile file not found!"
    fi
    echo ""
}

switch_profile() {
    local profile_name="$1"
    
    if [[ -z "$profile_name" ]]; then
        error "Profile name required"
        echo "Usage: $0 switch <profile_name>"
        exit 1
    fi
    
    local profile_dir="${PROFILES_DIR}/${profile_name}"
    
    if [[ ! -d "$profile_dir" ]]; then
        error "Profile not found: ${profile_name}"
        echo ""
        info "Available profiles:"
        list_profiles
        exit 1
    fi
    
    if [[ ! -f "${profile_dir}/init.lua" ]]; then
        error "Profile is missing init.lua: ${profile_name}"
        exit 1
    fi
    
    # Save profile
    echo "$profile_name" > "$PROFILE_FILE"
    
    success "Switched to profile: ${GREEN}${profile_name}${NC}"
    echo ""
    info "Restart Neovim to apply changes"
    info "Or run ':lua require(\"config.loader\").load_profile(\"${profile_name}\")' inside Neovim"
    echo ""
}

create_profile() {
    local profile_name="$1"
    
    if [[ -z "$profile_name" ]]; then
        error "Profile name required"
        echo "Usage: $0 create <profile_name>"
        exit 1
    fi
    
    local profile_dir="${PROFILES_DIR}/${profile_name}"
    
    if [[ -d "$profile_dir" ]]; then
        error "Profile already exists: ${profile_name}"
        exit 1
    fi
    
    # Create profile directory
    mkdir -p "$profile_dir"
    
    # Copy from default profile as template
    local default_dir="${PROFILES_DIR}/default"
    if [[ -d "$default_dir" ]]; then
        cp -r "$default_dir"/* "$profile_dir"/
        success "Created profile '${profile_name}' from default"
    else
        # Create minimal template
        cat > "${profile_dir}/init.lua" << 'EOF'
-- =============================================================================
-- Custom Profile Configuration
-- =============================================================================

-- Load core options and keymaps
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Setup lazy.nvim with your plugins
require("lazy").setup({
  spec = {
    -- Add your plugins here
  },
  defaults = {
    lazy = false,
    version = false,
  },
})
EOF
        success "Created new profile: ${profile_name}"
    fi
    
    info "Profile location: ${profile_dir}"
    echo ""
    info "Edit ${profile_dir}/init.lua to customize your profile"
    info "Then run: $0 switch ${profile_name}"
    echo ""
}

delete_profile() {
    local profile_name="$1"
    
    if [[ -z "$profile_name" ]]; then
        error "Profile name required"
        echo "Usage: $0 delete <profile_name>"
        exit 1
    fi
    
    local profile_dir="${PROFILES_DIR}/${profile_name}"
    
    if [[ ! -d "$profile_dir" ]]; then
        error "Profile not found: ${profile_name}"
        exit 1
    fi
    
    # Don't delete default profile
    if [[ "$profile_name" == "default" ]]; then
        error "Cannot delete the default profile"
        exit 1
    fi
    
    # Check if it's the current profile
    local current_profile
    current_profile=$(get_current_profile)
    
    if [[ "$profile_name" == "$current_profile" ]]; then
        warning "You're deleting the current profile!"
        read -rp "Continue? (y/N): " confirm
        if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
            info "Cancelled"
            exit 0
        fi
    fi
    
    # Delete profile
    rm -rf "$profile_dir"
    success "Deleted profile: ${profile_name}"
    
    # If it was current, switch to default
    if [[ "$profile_name" == "$current_profile" ]]; then
        echo "default" > "$PROFILE_FILE"
        info "Switched to default profile"
    fi
    echo ""
}

show_reload_command() {
    local current_profile
    current_profile=$(get_current_profile)
    
    echo ""
    info "To reload the current profile in Neovim, run:"
    echo ""
    echo "  :lua require(\"config.loader\").load_profile(\"${current_profile}\")"
    echo ""
    info "Or restart Neovim"
    echo ""
}

# =============================================================================
# Main Execution
# =============================================================================

main() {
    if [[ $# -eq 0 ]]; then
        show_help
        exit 0
    fi
    
    local command="$1"
    shift
    
    case "$command" in
        list|ls|l)
            list_profiles
            ;;
        current|cur|c)
            show_current_profile
            ;;
        switch|sw|s)
            switch_profile "$@"
            ;;
        create|new|add)
            create_profile "$@"
            ;;
        delete|del|rm|d)
            delete_profile "$@"
            ;;
        reload|restart|r)
            show_reload_command
            ;;
        help|h|--help|-h)
            show_help
            ;;
        *)
            error "Unknown command: $command"
            echo ""
            show_help
            exit 1
            ;;
    esac
}

# Run main function
main "$@"
