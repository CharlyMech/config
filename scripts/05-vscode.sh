#!/usr/bin/env bash
set -e
DOTFILES="${1:-$(cd "$(dirname "$0")/.." && pwd)}"

if ! command -v code &>/dev/null; then
  echo "⚠ 'code' not in PATH — skipping VSCode extensions"
  echo "  Add VSCode to PATH first: Cmd+Shift+P → 'Shell Command: Install code command'"
  exit 0
fi

echo "==> Installing VSCode extensions"
while IFS= read -r ext || [ -n "$ext" ]; do
  [[ -z "$ext" || "$ext" == \#* ]] && continue
  code --install-extension "$ext" --force 2>/dev/null || true
done < "$DOTFILES/vscode/extensions.txt"

echo "✓ VSCode extensions done"
