#!/usr/bin/env bash
set -e

FLUTTER_DIR="$HOME/sdk/flutter"

if [ ! -d "$FLUTTER_DIR" ]; then
  echo "==> Cloning Flutter (stable) → $FLUTTER_DIR"
  mkdir -p "$HOME/sdk"
  git clone --depth=1 -b stable https://github.com/flutter/flutter.git "$FLUTTER_DIR"
else
  echo "==> Flutter found, pulling latest stable"
  git -C "$FLUTTER_DIR" pull --ff-only
fi

echo "==> Precaching Flutter binaries (this may take a while)"
"$FLUTTER_DIR/bin/flutter" precache --universal 2>/dev/null || \
  "$FLUTTER_DIR/bin/flutter" precache

echo "==> flutter doctor"
"$FLUTTER_DIR/bin/flutter" doctor || true

echo "✓ Flutter done"
