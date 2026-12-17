#!/usr/bin/env bash
set -euo pipefail

CLAUDE_SRC="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_HOME="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"

link() {
  local source_file="$1" target="$2"
  if [ -L "$target" ] && [ "$(readlink "$target")" = "$source_file" ]; then
    echo "Symlink already correct: $target -> $source_file"
    return
  fi
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    mv "$target" "$target.bak"
    echo "Backed up $target to $target.bak"
  fi
  ln -sfn "$source_file" "$target"
  echo "Linked $target -> $source_file"
}

mkdir -p "$CLAUDE_HOME/skills"
link "$CLAUDE_SRC/CLAUDE.md" "$CLAUDE_HOME/CLAUDE.md"
for skill in "$CLAUDE_SRC"/skills/*/; do
  skill="${skill%/}"
  link "$skill" "$CLAUDE_HOME/skills/$(basename "$skill")"
done
