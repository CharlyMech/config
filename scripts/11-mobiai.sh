#!/usr/bin/env bash
set -e

if command -v antigravity &>/dev/null || [ -d "$HOME/.antigravity" ]; then
  echo "==> mobiAI already installed"
  exit 0
fi

echo "==> Installing mobiAI"
curl -fsSL https://www.mobiai.dev/install | bash

echo "✓ mobiAI done"
