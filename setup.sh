#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
failed=()

# Run a step; record failure instead of aborting so later steps still run.
step() {
  local name="$1"; shift
  echo ""
  echo "==> $name"
  if ! "$@"; then
    echo "!! $name failed"
    failed+=("$name")
  fi
}

# Install homebrew if missing
if ! command -v brew >/dev/null; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# Install Brewfile dependencies
ln -fs "$DOTFILES_DIR/Brewfile" ~/Brewfile
step "brew bundle" brew bundle --file=~/Brewfile

# Git — email is machine-specific and never stored in the repo.
# Set GIT_EMAIL to skip the prompt.
setup_git() {
  ln -fs "$DOTFILES_DIR/git/ignore_global" ~/.gitignore_global
  cp -n "$DOTFILES_DIR/git/config_defaults" ~/.gitconfig 2>/dev/null || true
  if [ -z "$(git config --global user.email || true)" ]; then
    local email="${GIT_EMAIL:-}"
    if [ -z "$email" ] && [ -t 0 ]; then
      read -rp "Git email for this machine: " email
    fi
    if [ -n "$email" ]; then
      git config --global user.email "$email"
    else
      echo "No git email set. Run: git config --global user.email you@example.com"
    fi
  fi
}
step "git" setup_git

# Symlinks
ln -fs "$DOTFILES_DIR/tmux/tmux.conf" ~/.tmux.conf
ln -fs "$DOTFILES_DIR/finicky.js" ~/.finicky.js

# Fonts
setup_fonts() {
  mkdir -p ~/Library/Fonts
  find "$DOTFILES_DIR/fonts" -name '*.ttf' -exec cp {} ~/Library/Fonts/ \;
}
step "fonts" setup_fonts

# Claude Code global instructions
setup_claude() {
  mkdir -p ~/.claude
  ln -fs "$DOTFILES_DIR/claude/CLAUDE.md" ~/.claude/CLAUDE.md
}
step "claude" setup_claude

# iTerm: load prefs from the repo
setup_iterm() {
  defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$DOTFILES_DIR/iterm"
  defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true
}
step "iterm" setup_iterm

# Per-tool setup
step "zsh" "$DOTFILES_DIR/zsh/setup.sh"
step "nvim" "$DOTFILES_DIR/nvim/setup.sh"
step "herdr" "$DOTFILES_DIR/herdr/setup.sh"

echo ""
if [ ${#failed[@]} -gt 0 ]; then
  echo "Finished with failures: ${failed[*]}"
  exit 1
fi
echo "All done. Open a new shell to get started."
