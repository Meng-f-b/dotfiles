#!/bin/bash

# ~/dotfiles/scripts/sync.sh

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cp ~/.bashrc "$DOTFILES_DIR/configs/.bashrc" 2>/dev/null || true
cp ~/.vimrc "$DOTFILES_DIR/configs/.vimrc" 2>/dev/null || true
cp ~/.gitconfig "$DOTFILES_DIR/configs/.gitconfig" 2>/dev/null || true

