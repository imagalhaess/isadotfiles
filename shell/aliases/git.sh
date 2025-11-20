#!/bin/bash
# Git aliases

# ═══════════════════════════════════════════════════════════════
# GIT BASICS
# ═══════════════════════════════════════════════════════════════

alias g='git'
alias gs='git status'
alias gss='git status -s'
alias ga='git add'
alias gaa='git add --all'
alias gap='git add -p'

# ═══════════════════════════════════════════════════════════════
# GIT COMMIT
# ═══════════════════════════════════════════════════════════════

alias gc='git commit -v'
alias gcm='git commit -m'
alias gca='git commit -v --amend'
alias gcan='git commit --amend --no-edit'
alias gcam='git commit -a -m'

# ═══════════════════════════════════════════════════════════════
# GIT BRANCH
# ═══════════════════════════════════════════════════════════════

alias gb='git branch'
alias gba='git branch -a'
alias gbd='git branch -d'
alias gbD='git branch -D'
alias gco='git checkout'
alias gcob='git checkout -b'
alias gcom='git checkout main 2>/dev/null || git checkout master'
alias gcod='git checkout develop'

# ═══════════════════════════════════════════════════════════════
# GIT PULL/PUSH
# ═══════════════════════════════════════════════════════════════

alias gl='git pull'
alias gp='git push'
alias gpf='git push --force-with-lease'
alias gpsup='git push --set-upstream origin $(git branch --show-current)'
alias gpu='git pull upstream'

# ═══════════════════════════════════════════════════════════════
# GIT DIFF
# ═══════════════════════════════════════════════════════════════

alias gd='git diff'
alias gds='git diff --staged'
alias gdc='git diff --cached'
alias gdw='git diff --word-diff'

# ═══════════════════════════════════════════════════════════════
# GIT LOG
# ═══════════════════════════════════════════════════════════════

alias glog='git log --oneline --decorate --graph'
alias gloga='git log --oneline --decorate --graph --all'
alias glo='git log --oneline --decorate'
alias glol='git log --graph --pretty='\''%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset'\'
alias glols='git log --graph --pretty='\''%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset'\'' --stat'
alias gcount='git shortlog -sn'

# ═══════════════════════════════════════════════════════════════
# GIT STASH
# ═══════════════════════════════════════════════════════════════

alias gsta='git stash'
alias gstaa='git stash apply'
alias gstc='git stash clear'
alias gstd='git stash drop'
alias gstl='git stash list'
alias gstp='git stash pop'
alias gsts='git stash show --text'
alias gstu='git stash --include-untracked'

# ═══════════════════════════════════════════════════════════════
# GIT REMOTE
# ═══════════════════════════════════════════════════════════════

alias gr='git remote'
alias grv='git remote -v'
alias gra='git remote add'
alias grset='git remote set-url'
alias gru='git remote update'

# ═══════════════════════════════════════════════════════════════
# GIT MERGE/REBASE
# ═══════════════════════════════════════════════════════════════

alias gm='git merge'
alias gma='git merge --abort'
alias gms='git merge --squash'
alias grb='git rebase'
alias grba='git rebase --abort'
alias grbc='git rebase --continue'
alias grbi='git rebase -i'
alias grbs='git rebase --skip'

# ═══════════════════════════════════════════════════════════════
# GIT UNDO
# ═══════════════════════════════════════════════════════════════

alias gundo='git reset --soft HEAD~1'
alias greset='git reset --hard'
alias gclean='git clean -fd'

# ═══════════════════════════════════════════════════════════════
# GIT MISC
# ═══════════════════════════════════════════════════════════════

alias gwip='git add -A; git rm $(git ls-files --deleted) 2> /dev/null; git commit --no-verify --no-gpg-sign -m "--wip-- [skip ci]"'
alias gunwip='git log -n 1 | grep -q -c "\-\-wip\-\-" && git reset HEAD~1'
alias gignore='git update-index --assume-unchanged'
alias gunignore='git update-index --no-assume-unchanged'
alias gignored='git ls-files -v | grep "^[[:lower:]]"'

# ═══════════════════════════════════════════════════════════════
# GIT FUNCTIONS
# ═══════════════════════════════════════════════════════════════

# Create a new git repository and make initial commit
ginit() {
    git init
    git add .
    git commit -m "Initial commit"
}

# Clone a repository and cd into it
gclone() {
    git clone "$1" && cd "$(basename "$1" .git)"
}

# Quick commit and push
gcp() {
    git add -A
    git commit -m "$1"
    git push
}

# Create new branch and checkout
gnb() {
    git checkout -b "$1"
    git push -u origin "$1"
}

# Delete branch locally and remotely
gdb() {
    git branch -D "$1"
    git push origin --delete "$1"
}

# Show git root directory
groot() {
    cd "$(git rev-parse --show-toplevel)"
}
