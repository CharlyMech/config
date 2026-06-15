#!/usr/bin/env bash
set -e
DOTFILES="${1:-$(cd "$(dirname "$0")/.." && pwd)}"

echo "==> Applying macOS defaults"
bash "$DOTFILES/macos/defaults.sh"
echo "✓ macOS defaults done"
