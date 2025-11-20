#!/bin/bash
# Dotfiles installation script for Linux/WSL2
# Author: imagalhaess

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Script directory
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Flags
DRY_RUN=false
MINIMAL=false
NO_GUI=false

# Parse arguments
for arg in "$@"; do
    case $arg in
        --dry-run)
            DRY_RUN=true
            ;;
        --minimal)
            MINIMAL=true
            ;;
        --no-gui)
            NO_GUI=true
            ;;
        -h|--help)
            echo "Usage: ./install.sh [OPTIONS]"
            echo ""
            echo "Options:"
            echo "  --dry-run      Preview changes without installing"
            echo "  --minimal      Install only essentials"
            echo "  --no-gui       Skip GUI applications"
            echo "  -h, --help     Show this help"
            exit 0
            ;;
    esac
done

# Header
echo -e "${CYAN}╔═══════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║              🔧 Dotfiles Installation 🔧                  ║${NC}"
echo -e "${CYAN}╚═══════════════════════════════════════════════════════════╝${NC}"
echo ""

if [ "$DRY_RUN" = true ]; then
    echo -e "${YELLOW}🔍 DRY RUN MODE - No changes will be made${NC}"
    echo ""
fi

# Check if running as root
if [ "$EUID" -eq 0 ]; then
    echo -e "${RED}❌ Do not run as root/sudo!${NC}"
    exit 1
fi

# Detect OS
if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
    VER=$VERSION_ID
else
    echo -e "${RED}❌ Cannot detect OS${NC}"
    exit 1
fi

echo -e "${GREEN}✓${NC} Detected OS: $OS $VER"
echo ""

# Update system
echo -e "${BLUE}📦 Updating system...${NC}"
if [ "$DRY_RUN" = false ]; then
    sudo apt update && sudo apt upgrade -y
fi
echo -e "${GREEN}✓${NC} System updated"
echo ""

# Install essential packages
echo -e "${BLUE}📦 Installing essential packages...${NC}"
ESSENTIAL_PACKAGES="git curl wget build-essential software-properties-common"

if [ "$DRY_RUN" = false ]; then
    sudo apt install -y $ESSENTIAL_PACKAGES
fi
echo -e "${GREEN}✓${NC} Essential packages installed"
echo ""

# Install additional tools
if [ "$MINIMAL" = false ]; then
    echo -e "${BLUE}📦 Installing additional tools...${NC}"
    TOOLS="tree jq htop tmux fzf ripgrep bat fd-find"

    if [ "$DRY_RUN" = false ]; then
        sudo apt install -y $TOOLS 2>/dev/null || true
    fi
    echo -e "${GREEN}✓${NC} Additional tools installed"
    echo ""
fi

# Install Python development tools
echo -e "${BLUE}🐍 Setting up Python...${NC}"
if [ "$DRY_RUN" = false ]; then
    sudo apt install -y python3 python3-pip python3-venv
    pip3 install --user pipx
    pipx ensurepath
fi
echo -e "${GREEN}✓${NC} Python setup complete"
echo ""

# Install Poetry
if [ "$MINIMAL" = false ]; then
    echo -e "${BLUE}📦 Installing Poetry...${NC}"
    if [ "$DRY_RUN" = false ]; then
        curl -sSL https://install.python-poetry.org | python3 - || true
    fi
    echo -e "${GREEN}✓${NC} Poetry installed"
    echo ""
fi

# Create symlinks for dotfiles
echo -e "${BLUE}🔗 Creating symlinks...${NC}"

create_symlink() {
    local source="$1"
    local target="$2"
    local backup_dir="$HOME/.dotfiles_backup_$(date +%Y%m%d)"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
        if [ "$DRY_RUN" = false ]; then
            mkdir -p "$backup_dir"
            mv "$target" "$backup_dir/"
            echo -e "  ${YELLOW}Backed up${NC} $target"
        fi
    fi

    if [ "$DRY_RUN" = false ]; then
        ln -sf "$source" "$target"
    fi
    echo -e "  ${GREEN}✓${NC} $target → $source"
}

# Bash
create_symlink "$DOTFILES_DIR/shell/.bashrc" "$HOME/.bashrc"
create_symlink "$DOTFILES_DIR/shell/.bash_aliases" "$HOME/.bash_aliases"

# Git
create_symlink "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"
create_symlink "$DOTFILES_DIR/git/.gitignore_global" "$HOME/.gitignore_global"
create_symlink "$DOTFILES_DIR/git/.gitmessage" "$HOME/.gitmessage"

echo ""

# VSCode extensions
if [ "$NO_GUI" = false ]; then
    echo -e "${BLUE}📦 Installing VSCode extensions...${NC}"
    if command -v code &> /dev/null; then
        if [ "$DRY_RUN" = false ]; then
            "$DOTFILES_DIR/vscode/install-extensions.sh" || true
        fi
        echo -e "${GREEN}✓${NC} VSCode extensions processed"
    else
        echo -e "${YELLOW}⚠${NC} VSCode not found, skipping extensions"
    fi
    echo ""
fi

# Git hooks
echo -e "${BLUE}🔗 Installing Git hooks...${NC}"
if [ "$DRY_RUN" = false ]; then
    mkdir -p "$HOME/.git-templates/hooks"
    cp "$DOTFILES_DIR/git/hooks/pre-commit" "$HOME/.git-templates/hooks/"
    chmod +x "$HOME/.git-templates/hooks/pre-commit"
    git config --global init.templatedir "$HOME/.git-templates"
fi
echo -e "${GREEN}✓${NC} Git hooks installed"
echo ""

# Final message
echo ""
echo -e "${CYAN}╔═══════════════════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║              ✅ Installation Complete! ✅                 ║${NC}"
echo -e "${CYAN}╚═══════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}Next steps:${NC}"
echo -e "  1. Reload shell: ${YELLOW}source ~/.bashrc${NC}"
echo -e "  2. Verify: ${YELLOW}make test${NC}"
echo -e "  3. Check Docker: Enable WSL2 integration in Docker Desktop"
echo ""

if [ "$DRY_RUN" = true ]; then
    echo -e "${YELLOW}This was a dry run. Run without --dry-run to apply changes.${NC}"
    echo ""
fi
