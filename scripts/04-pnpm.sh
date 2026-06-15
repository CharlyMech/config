#!/usr/bin/env bash
set -e

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm use 22 2>/dev/null || true

if ! command -v pnpm &>/dev/null; then
  echo "==> Installing pnpm"
  npm install -g pnpm
fi

echo "✓ pnpm $(pnpm -v)"
