#!/usr/bin/env bash
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo "╔══════════════════════════════════════╗"
echo "║   CharlyMech dotfiles installer      ║"
echo "╚══════════════════════════════════════╝"
echo ""

# Xcode Command Line Tools
if ! xcode-select -p &>/dev/null; then
  echo "==> Installing Xcode CLT"
  xcode-select --install
  echo "  Wait for Xcode CLT to finish, then re-run this script"
  exit 1
fi

# Run all scripts in order
for script in "$DOTFILES"/scripts/*.sh; do
  name="$(basename "$script")"
  echo ""
  echo "──────────────────────────────────────"
  echo "  $name"
  echo "──────────────────────────────────────"
  bash "$script" "$DOTFILES"
done

# Symlinks
echo ""
echo "==> Symlinking dotfiles"
ln -sf "$DOTFILES/shell/.zshrc"           "$HOME/.zshrc"
ln -sf "$DOTFILES/git/.gitconfig"         "$HOME/.gitconfig"
ln -sf "$DOTFILES/git/.gitignore_global"  "$HOME/.gitignore_global"

mkdir -p "$HOME/.config/opencode"
ln -sf "$DOTFILES/opencode/opencode.jsonc" "$HOME/.config/opencode/opencode.jsonc"

mkdir -p "$HOME/.warp"
ln -sf "$DOTFILES/warp/settings.toml"    "$HOME/.warp/settings.toml"

# Claude skills
echo "==> Installing Claude Code skills"
mkdir -p "$HOME/.claude/commands"
cp -r "$DOTFILES/claude/skills/." "$HOME/.claude/commands/"

echo ""
echo "╔══════════════════════════════════════╗"
echo "║   ✓ Installation complete!           ║"
echo "╚══════════════════════════════════════╝"
echo ""
echo "Manual steps:"
echo "  1. Install Miniconda → https://docs.conda.io/en/latest/miniconda.html"
echo "     Then run: bash scripts/08-conda-envs.sh"
echo "  2. Install Android Studio → https://developer.android.com/studio"
echo "  3. Install Windsurf → https://codeium.com/windsurf"
echo "  4. Add SSH keys to GitHub (see output of scripts/13-github-ssh.sh)"
echo "  5. Restart terminal"
echo ""
