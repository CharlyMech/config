#!/usr/bin/env bash
set -e
DOTFILES="${1:-$(cd "$(dirname "$0")/.." && pwd)}"

if ! command -v brew &>/dev/null; then
  echo "==> Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

echo "==> brew bundle"
brew bundle --file="$DOTFILES/Brewfile" --no-lock

echo "✓ Homebrew done"
