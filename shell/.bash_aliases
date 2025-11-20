# ~/.bash_aliases
# General aliases for bash

# ═══════════════════════════════════════════════════════════════
# LS ALIASES
# ═══════════════════════════════════════════════════════════════

alias ll='ls -alFh'
alias la='ls -A'
alias l='ls -CF'
alias ls='ls --color=auto'
alias lh='ls -lh'
alias lt='ls -ltrh'  # Sort by time, newest last
alias lsize='ls -lhS'  # Sort by size

# ═══════════════════════════════════════════════════════════════
# NAVIGATION
# ═══════════════════════════════════════════════════════════════

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ~='cd ~'
alias -- -='cd -'

# ═══════════════════════════════════════════════════════════════
# SAFETY
# ═══════════════════════════════════════════════════════════════

alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
alias mkdir='mkdir -pv'

# ═══════════════════════════════════════════════════════════════
# SYSTEM
# ═══════════════════════════════════════════════════════════════

alias update='sudo apt update && sudo apt upgrade -y'
alias install='sudo apt install'
alias remove='sudo apt remove'
alias search='apt search'
alias clean='sudo apt autoremove && sudo apt autoclean'

# ═══════════════════════════════════════════════════════════════
# PROCESSES
# ═══════════════════════════════════════════════════════════════

alias psg='ps aux | grep -v grep | grep -i -e VSZ -e'
alias topcpu='ps aux | sort -nk 3,3 | tail -n 10'
alias topmem='ps aux | sort -nk 4,4 | tail -n 10'

# ═══════════════════════════════════════════════════════════════
# NETWORK
# ═══════════════════════════════════════════════════════════════

alias ports='netstat -tulanp'
alias myip='curl -s ifconfig.me'
alias localip='hostname -I'
alias ping='ping -c 5'
alias pingg='ping google.com'

# ═══════════════════════════════════════════════════════════════
# UTILITIES
# ═══════════════════════════════════════════════════════════════

alias h='history'
alias hg='history | grep'
alias c='clear'
alias x='exit'
alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'
alias diff='diff --color=auto'

# ═══════════════════════════════════════════════════════════════
# DISK USAGE
# ═══════════════════════════════════════════════════════════════

alias df='df -h'
alias du='du -h'
alias du1='du -h --max-depth=1'
alias ducks='du -csh * | sort -rh | head -11'  # Top 10 largest

# ═══════════════════════════════════════════════════════════════
# SHORTCUTS
# ═══════════════════════════════════════════════════════════════

alias home='cd ~'
alias projects='cd ~/Projetos'
alias dotfiles='cd ~/.dotfiles'
alias docs='cd ~/Documents'
alias downloads='cd ~/Downloads'

# ═══════════════════════════════════════════════════════════════
# EDITORS
# ═══════════════════════════════════════════════════════════════

alias v='code'
alias vim='vim'
alias nano='nano -w'

# ═══════════════════════════════════════════════════════════════
# TOOLS
# ═══════════════════════════════════════════════════════════════

# Better versions (if installed)
if command -v bat >/dev/null 2>&1; then
    alias cat='bat --paging=never'
    alias catp='bat'
fi

if command -v exa >/dev/null 2>&1; then
    alias ls='exa'
    alias ll='exa -alh'
    alias tree='exa --tree'
fi

if command -v rg >/dev/null 2>&1; then
    alias grep='rg'
fi

# ═══════════════════════════════════════════════════════════════
# TMUX
# ═══════════════════════════════════════════════════════════════

alias ta='tmux attach -t'
alias tad='tmux attach -d -t'
alias ts='tmux new-session -s'
alias tl='tmux list-sessions'
alias tksv='tmux kill-server'
alias tkss='tmux kill-session -t'

# ═══════════════════════════════════════════════════════════════
# RELOAD
# ═══════════════════════════════════════════════════════════════

alias reload='source ~/.bashrc'
alias bashrc='code ~/.bashrc'
alias aliases='code ~/.bash_aliases'
