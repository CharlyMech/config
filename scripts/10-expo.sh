#!/usr/bin/env bash
set -e

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm use 22 2>/dev/null || true

echo "==> Installing Expo CLI tools"
npm install -g expo-cli eas-cli @expo/ngrok 2>/dev/null || \
  npx expo --version || true

echo "==> Installing React Native CLI"
npm install -g react-native-cli 2>/dev/null || true

echo "✓ Expo done"
echo "  expo --version: $(npx expo --version 2>/dev/null || echo 'use npx expo')"
echo "  eas --version:  $(eas --version 2>/dev/null || echo 'not found')"
