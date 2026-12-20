#!/bin/bash
# Dotfiles setup script — run this on a new machine after cloning the repo.
# Usage: cd ~/dotfiles && bash setup.sh

set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

info()  { echo -e "\033[1;34m→\033[0m $1"; }
ok()    { echo -e "\033[1;32m✓\033[0m $1"; }
warn()  { echo -e "\033[1;33m⚠\033[0m $1"; }

link() {
  local src="$DOTFILES/$1"
  local dest="$HOME/$2"

  if [ ! -e "$src" ]; then
    warn "Source missing: $src"
    return
  fi

  mkdir -p "$(dirname "$dest")"

  if [ -L "$dest" ]; then
    local current
    current="$(readlink "$dest")"
    if [ "$current" = "$src" ]; then
      ok "$2 already linked"
      return
    fi
    warn "$2 exists as symlink → $current (replacing)"
    rm "$dest"
  elif [ -e "$dest" ]; then
    local backup="${dest}.bak-$(date +%Y%m%d%H%M%S)"
    warn "$2 exists (backing up to $backup)"
    mv "$dest" "$backup"
  fi

  ln -sf "$src" "$dest"
  ok "linked $2 → $1"
}

# ── Shell ────────────────────────────────────────────────────────────
info "Setting up shell configs..."
link shell/zshrc        .zshrc
link shell/zshenv       .zshenv
link shell/bashrc       .bashrc
link shell/bash_profile .bash_profile
link shell/profile      .profile

# ── Git ──────────────────────────────────────────────────────────────
info "Setting up git configs..."
link git/gitconfig        .gitconfig
link git/gitignore        .gitignore
link git/gitignore_global .config/git/ignore
link git/allowed_signers  .config/git/allowed_signers

# ── Editors ──────────────────────────────────────────────────────────
info "Setting up editor configs..."
link editor/vimrc             .vimrc
link editor/nvim              .config/nvim
link editor/starship.toml     .config/starship.toml
link editor/zed/settings.json .config/zed/settings.json

# ── Terminal ─────────────────────────────────────────────────────────
info "Setting up terminal configs..."
link tmux/tmux.conf .tmux.conf
link ghostty        .config/ghostty

# ── GitHub CLI ───────────────────────────────────────────────────────
# Only config.yml is linked; hosts.yml holds account state and stays local.
info "Setting up GitHub CLI config..."
link gh/config.yml .config/gh/config.yml

# ── Done ─────────────────────────────────────────────────────────────
echo ""
echo -e "\033[1;36mSetup complete!\033[0m"
echo "Next:"
echo "  1. Install the tools from the README (starship, zoxide, fzf, ...)"
echo "  2. Run: gh auth login && gh auth setup-git"
echo "  3. Open a new terminal"
