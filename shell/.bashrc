# ~/.bashrc: executed by bash(1) for non-login shells.

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# History configuration
HISTCONTROL=ignoreboth:erasedups
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend

# Check window size after each command
shopt -s checkwinsize

# Enable ** glob pattern
shopt -s globstar 2>/dev/null

# Make less more friendly for non-text input files
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# Set variable identifying the chroot you work in
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# Set a fancy prompt (with git branch if available)
if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
    # Color prompt
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]$(__git_ps1 " (\[\033[0;33m\]%s\[\033[00m\])")\$ '
else
    # Simple prompt
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w$(__git_ps1 " (%s)")\$ '
fi

# If this is an xterm set the title
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# Enable color support for ls, grep, etc
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# Colored GCC warnings and errors
export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# ═══════════════════════════════════════════════════════════════
# LOAD ALIASES
# ═══════════════════════════════════════════════════════════════

# Load main aliases file
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# Load organized aliases from dotfiles
if [ -d ~/.dotfiles/shell/aliases ]; then
    for alias_file in ~/.dotfiles/shell/aliases/*.sh; do
        [ -f "$alias_file" ] && source "$alias_file"
    done
fi

# ═══════════════════════════════════════════════════════════════
# BASH COMPLETION
# ═══════════════════════════════════════════════════════════════

# Enable programmable completion features
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# Git completion
if [ -f /usr/share/bash-completion/completions/git ]; then
    source /usr/share/bash-completion/completions/git
fi

# ═══════════════════════════════════════════════════════════════
# ENVIRONMENT VARIABLES
# ═══════════════════════════════════════════════════════════════

# Default editor
export EDITOR='code --wait'
export VISUAL='code --wait'

# Python
export PYTHONDONTWRITEBYTECODE=1  # Don't write .pyc files
export PYTHONUNBUFFERED=1         # Unbuffered output
export PIPENV_VENV_IN_PROJECT=1   # Create venv in project dir

# Node
export NODE_ENV=development

# Less settings
export LESS='-R -F -X'
export LESSCHARSET='utf-8'

# Language
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# XDG Base Directory
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"

# ═══════════════════════════════════════════════════════════════
# PATH MODIFICATIONS
# ═══════════════════════════════════════════════════════════════

# Add local bin to PATH
if [ -d "$HOME/.local/bin" ]; then
    export PATH="$HOME/.local/bin:$PATH"
fi

# Add dotfiles scripts to PATH
if [ -d "$HOME/.dotfiles/scripts" ]; then
    export PATH="$HOME/.dotfiles/scripts:$PATH"
fi

# Poetry
if [ -d "$HOME/.local/share/pypoetry" ]; then
    export PATH="$HOME/.local/share/pypoetry/venv/bin:$PATH"
fi

# ═══════════════════════════════════════════════════════════════
# TOOL INITIALIZATIONS
# ═══════════════════════════════════════════════════════════════

# NVM (Node Version Manager)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Pyenv
if command -v pyenv >/dev/null 2>&1; then
    export PYENV_ROOT="$HOME/.pyenv"
    export PATH="$PYENV_ROOT/bin:$PATH"
    eval "$(pyenv init -)"
fi

# Starship prompt (if installed)
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init bash)"
fi

# FZF (fuzzy finder)
if command -v fzf >/dev/null 2>&1; then
    [ -f ~/.fzf.bash ] && source ~/.fzf.bash

    # FZF settings
    export FZF_DEFAULT_OPTS='
        --height 40%
        --layout=reverse
        --border
        --inline-info
        --preview "cat {}"
        --color=dark
        --color=fg:-1,bg:-1,hl:#5fff87,fg+:-1,bg+:-1,hl+:#ffaf5f
        --color=info:#af87ff,prompt:#5fff87,pointer:#ff87d7,marker:#ff87d7,spinner:#ff87d7
    '

    # Use rg if available
    if command -v rg >/dev/null 2>&1; then
        export FZF_DEFAULT_COMMAND='rg --files --hidden --follow --glob "!.git/*"'
    fi
fi

# ═══════════════════════════════════════════════════════════════
# FUNCTIONS
# ═══════════════════════════════════════════════════════════════

# Create directory and cd into it
mkcd() {
    mkdir -p "$1" && cd "$1"
}

# Extract archives
extract() {
    if [ -f "$1" ]; then
        case "$1" in
            *.tar.bz2)   tar xjf "$1"     ;;
            *.tar.gz)    tar xzf "$1"     ;;
            *.bz2)       bunzip2 "$1"     ;;
            *.rar)       unrar x "$1"     ;;
            *.gz)        gunzip "$1"      ;;
            *.tar)       tar xf "$1"      ;;
            *.tbz2)      tar xjf "$1"     ;;
            *.tgz)       tar xzf "$1"     ;;
            *.zip)       unzip "$1"       ;;
            *.Z)         uncompress "$1"  ;;
            *.7z)        7z x "$1"        ;;
            *)           echo "'$1' cannot be extracted via extract()" ;;
        esac
    else
        echo "'$1' is not a valid file"
    fi
}

# Find file by name
ff() {
    find . -type f -iname "*$1*"
}

# Find directory by name
fd() {
    find . -type d -iname "*$1*"
}

# Git branch in prompt helper
__git_ps1() {
    if command -v git >/dev/null 2>&1; then
        local branch=$(git branch 2>/dev/null | grep '^*' | colrm 1 2)
        if [ "$branch" ]; then
            printf "$1" "$branch"
        fi
    fi
}

# Activate Python virtual environment
venv() {
    if [ -d "venv" ]; then
        source venv/bin/activate
    elif [ -d ".venv" ]; then
        source .venv/bin/activate
    else
        echo "No virtual environment found (venv or .venv)"
        return 1
    fi
}

# Show system info
sysinfo() {
    echo "═══════════════════════════════════════"
    echo "       SYSTEM INFORMATION"
    echo "═══════════════════════════════════════"
    echo "OS: $(lsb_release -ds 2>/dev/null || cat /etc/*release 2>/dev/null | head -n1)"
    echo "Kernel: $(uname -r)"
    echo "Hostname: $(hostname)"
    echo "Uptime: $(uptime -p 2>/dev/null || uptime)"
    echo "Shell: $SHELL"
    echo "User: $(whoami)"
    echo "Home: $HOME"
    echo "═══════════════════════════════════════"
}

# ═══════════════════════════════════════════════════════════════
# WELCOME MESSAGE
# ═══════════════════════════════════════════════════════════════

# Show welcome message on interactive shell
if [ -n "$PS1" ]; then
    echo "🚀 Welcome back, $(whoami)!"
    echo "💻 $(lsb_release -ds 2>/dev/null || echo 'Linux')"

    # Show git status if in a git repo
    if git rev-parse --git-dir > /dev/null 2>&1; then
        echo "📁 Git repo: $(basename $(git rev-parse --show-toplevel))"
        echo "🌿 Branch: $(git branch --show-current 2>/dev/null)"
    fi

    echo ""
fi
