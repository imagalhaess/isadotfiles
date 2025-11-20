#!/bin/bash
# Navigation and productivity aliases

# ═══════════════════════════════════════════════════════════════
# QUICK NAVIGATION
# ═══════════════════════════════════════════════════════════════

alias home='cd ~'
alias root='cd /'
alias projects='cd ~/Projetos'
alias docs='cd ~/Documents'
alias downloads='cd ~/Downloads'
alias desktop='cd ~/Desktop'
alias dotfiles='cd ~/.dotfiles'

# Windows mounts (WSL2 specific)
alias c='cd /mnt/c'
alias d='cd /mnt/d'
alias winuser='cd /mnt/c/Users/$USER'

# Common project directories
alias work='cd ~/Projetos/trabalho 2>/dev/null || cd ~/work'
alias personal='cd ~/Projetos/pessoal 2>/dev/null || cd ~/personal'

# ═══════════════════════════════════════════════════════════════
# DIRECTORY OPERATIONS
# ═══════════════════════════════════════════════════════════════

# Create directory and cd into it
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Go up N directories
up() {
    local d=""
    local limit=${1:-1}
    for ((i=1; i<=limit; i++)); do
        d=$d/..
    done
    d=$(echo $d | sed 's/^\///')
    if [ -z "$d" ]; then
        d=..
    fi
    cd $d
}

# Go to project root (git root or first parent with venv)
root() {
    local current_dir="$PWD"
    while [ "$current_dir" != "/" ]; do
        if [ -d "$current_dir/.git" ] || [ -d "$current_dir/.venv" ] || [ -d "$current_dir/venv" ]; then
            cd "$current_dir"
            return 0
        fi
        current_dir=$(dirname "$current_dir")
    done
    echo "Not in a project directory"
    return 1
}

# ═══════════════════════════════════════════════════════════════
# DIRECTORY LISTING
# ═══════════════════════════════════════════════════════════════

# Show directory tree
alias tree='tree -C -I "node_modules|__pycache__|.git|.venv|venv"'
alias tree2='tree -L 2'
alias tree3='tree -L 3'

# Show only directories
alias lsd='ls -d */'
alias lsda='ls -da .*/ */'

# ═══════════════════════════════════════════════════════════════
# FILE SEARCH
# ═══════════════════════════════════════════════════════════════

# Find file by name (case insensitive)
ff() {
    find . -type f -iname "*$1*" 2>/dev/null
}

# Find directory by name (case insensitive)
fd() {
    find . -type d -iname "*$1*" 2>/dev/null
}

# Find in files (content search)
fif() {
    grep -rinw . -e "$1" 2>/dev/null
}

# Better search with ripgrep (if available)
if command -v rg >/dev/null 2>&1; then
    alias search='rg -i'
    alias searcha='rg -i --hidden'
fi

# ═══════════════════════════════════════════════════════════════
# BOOKMARKS
# ═══════════════════════════════════════════════════════════════

# Save current directory as bookmark
bookmark() {
    local bookmark_file="$HOME/.bookmarks"
    local name="$1"
    local path="${2:-$PWD}"

    if [ -z "$name" ]; then
        echo "Usage: bookmark <name> [path]"
        return 1
    fi

    echo "$name=$path" >> "$bookmark_file"
    echo "✅ Bookmark '$name' saved: $path"
}

# Go to bookmarked directory
goto() {
    local bookmark_file="$HOME/.bookmarks"
    local name="$1"

    if [ -z "$name" ]; then
        echo "Usage: goto <bookmark_name>"
        echo "Available bookmarks:"
        [ -f "$bookmark_file" ] && cat "$bookmark_file" || echo "  No bookmarks saved yet"
        return 1
    fi

    if [ ! -f "$bookmark_file" ]; then
        echo "❌ No bookmarks file found"
        return 1
    fi

    local path=$(grep "^$name=" "$bookmark_file" | cut -d= -f2)

    if [ -z "$path" ]; then
        echo "❌ Bookmark '$name' not found"
        return 1
    fi

    cd "$path"
}

# List all bookmarks
bookmarks() {
    local bookmark_file="$HOME/.bookmarks"

    if [ ! -f "$bookmark_file" ]; then
        echo "No bookmarks saved yet"
        return 0
    fi

    echo "📚 Saved Bookmarks:"
    echo "═══════════════════════════════════════"
    while IFS='=' read -r name path; do
        printf "  %-20s %s\n" "$name" "$path"
    done < "$bookmark_file"
}

# Delete a bookmark
unbookmark() {
    local bookmark_file="$HOME/.bookmarks"
    local name="$1"

    if [ -z "$name" ]; then
        echo "Usage: unbookmark <name>"
        return 1
    fi

    if [ ! -f "$bookmark_file" ]; then
        echo "❌ No bookmarks file found"
        return 1
    fi

    sed -i "/^$name=/d" "$bookmark_file"
    echo "✅ Bookmark '$name' deleted"
}

# ═══════════════════════════════════════════════════════════════
# HISTORY NAVIGATION
# ═══════════════════════════════════════════════════════════════

# Show directory history
alias dh='dirs -v'

# Push directory to stack and cd
pd() {
    pushd "$1" > /dev/null
}

# Pop directory from stack
alias pd-='popd > /dev/null'

# Rotate directory stack
alias pd+='pushd > /dev/null'

# ═══════════════════════════════════════════════════════════════
# PROJECT INITIALIZATION
# ═══════════════════════════════════════════════════════════════

# Create Python project structure
mkpyproject() {
    local name="$1"
    if [ -z "$name" ]; then
        echo "Usage: mkpyproject <project_name>"
        return 1
    fi

    mkdir -p "$name"
    cd "$name"

    # Create directory structure
    mkdir -p src tests docs
    touch README.md .gitignore requirements.txt setup.py
    python3 -m venv .venv

    # Create basic .gitignore
    cat > .gitignore << EOF
.venv/
__pycache__/
*.pyc
.env
EOF

    echo "✅ Python project '$name' created!"
    tree
}

# Create Django project structure
mkdjproject() {
    local name="$1"
    if [ -z "$name" ]; then
        echo "Usage: mkdjproject <project_name>"
        return 1
    fi

    mkdir -p "$name"
    cd "$name"

    # Create venv
    python3 -m venv .venv
    source .venv/bin/activate

    # Install Django
    pip install django djangorestframework python-decouple

    # Create project
    django-admin startproject config .

    # Create basic structure
    mkdir -p static media templates
    touch .env README.md requirements.txt

    # Save requirements
    pip freeze > requirements.txt

    echo "✅ Django project '$name' created!"
    tree -L 2
}
