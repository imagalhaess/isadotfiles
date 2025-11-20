#!/bin/bash
# Backup current dotfiles

BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

echo "📦 Creating backup in: $BACKUP_DIR"
mkdir -p "$BACKUP_DIR"

# Backup files
[ -f ~/.bashrc ] && cp ~/.bashrc "$BACKUP_DIR/"
[ -f ~/.bash_aliases ] && cp ~/.bash_aliases "$BACKUP_DIR/"
[ -f ~/.gitconfig ] && cp ~/.gitconfig "$BACKUP_DIR/"
[ -f ~/.gitignore_global ] && cp ~/.gitignore_global "$BACKUP_DIR/"
[ -d ~/.ssh ] && cp -r ~/.ssh "$BACKUP_DIR/ssh_backup"

echo "✅ Backup complete: $BACKUP_DIR"
