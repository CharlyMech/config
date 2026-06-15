#!/usr/bin/env bash
set -e

echo "==> Installing Kotlin + Gradle"
brew install kotlin gradle 2>/dev/null || brew upgrade kotlin gradle 2>/dev/null || true

echo "==> Installing kdoctor (KMP doctor)"
brew install kdoctor 2>/dev/null || true

echo "==> Kotlin version: $(kotlin -version 2>&1)"
echo "==> Gradle version: $(gradle -version 2>/dev/null | head -2)"
echo ""
echo "✓ Kotlin done"
echo "  Run 'kdoctor' to verify KMP setup after Android Studio is installed"
