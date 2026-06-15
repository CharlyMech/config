#!/usr/bin/env bash
set -e
DOTFILES="${1:-$(cd "$(dirname "$0")/.." && pwd)}"

echo "==> Setting up SSH keys for GitHub (2 accounts)"

# Personal account
if [ ! -f "$HOME/.ssh/id_rsa" ]; then
  echo "  Generating key for CharlyMech (personal)"
  ssh-keygen -t rsa -b 4096 -C "sanchezreciocarlos99@gmail.com" \
    -f "$HOME/.ssh/id_rsa" -N ""
fi

# Esloogan account
if [ ! -f "$HOME/.ssh/slgn_rsa" ]; then
  echo "  Generating key for Esloogan account"
  ssh-keygen -t rsa -b 4096 -C "esloogan@github" \
    -f "$HOME/.ssh/slgn_rsa" -N ""
fi

# Permissions
chmod 700 "$HOME/.ssh"
chmod 600 "$HOME/.ssh/id_rsa" "$HOME/.ssh/slgn_rsa" 2>/dev/null || true

# SSH config
cp "$DOTFILES/shell/ssh_config" "$HOME/.ssh/config"
chmod 600 "$HOME/.ssh/config"

# Add to keychain
ssh-add --apple-use-keychain "$HOME/.ssh/id_rsa" 2>/dev/null || true
ssh-add --apple-use-keychain "$HOME/.ssh/slgn_rsa" 2>/dev/null || true

# gh config
mkdir -p "$HOME/.config/gh"
[ ! -f "$HOME/.config/gh/config.yml" ] && \
  cp "$DOTFILES/gh/config.yml" "$HOME/.config/gh/config.yml"

echo ""
echo "✓ SSH done. MANUAL STEPS REQUIRED:"
echo ""
echo "  1. Add personal key to github.com/CharlyMech:"
echo "     cat ~/.ssh/id_rsa.pub | pbcopy"
echo "     → github.com/settings/ssh → New SSH key"
echo ""
echo "  2. Add Esloogan key to that GitHub account:"
echo "     cat ~/.ssh/slgn_rsa.pub | pbcopy"
echo "     → github.com/settings/ssh → New SSH key"
echo ""
echo "  3. Authenticate GitHub CLI:"
echo "     gh auth login"
echo ""
echo "  4. Test connections:"
echo "     ssh -T git@github.com"
echo "     ssh -T git@esloogan"
