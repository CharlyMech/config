#!/usr/bin/env bash
set -e

NVM_VERSION="v0.40.3"

if [ ! -d "$HOME/.nvm" ]; then
  echo "==> Installing NVM $NVM_VERSION"
  curl -o- "https://raw.githubusercontent.com/nvm-sh/nvm/$NVM_VERSION/install.sh" | bash
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

echo "==> Installing Node versions"
nvm install 14 --no-progress
nvm install 22 --no-progress
nvm install 24 --no-progress
nvm alias default 22
nvm use 22

echo "==> Installing global npm packages"
npm_globals=(
  "@angular/cli"
  "@ionic/cli"
  "@nestjs/cli"
  "@openai/codex"
  "cordova-res"
  "corepack"
  "firebase-tools"
  "generator-code"
  "native-run"
  "typescript"
  "vsce"
  "yo"
)
npm install -g "${npm_globals[@]}"

echo "✓ Node done (default: 22)"
