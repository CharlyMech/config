export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="passion"

plugins=(
	git
	npm
	zsh-autosuggestions
	zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# NVM
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# Flutter
export PATH="$HOME/sdk/flutter/bin:$PATH"
export PATH="$PATH":"$HOME/.pub-cache/bin"

# MySQL Client
export PATH="/opt/homebrew/opt/mysql-client/bin:$PATH"

# Android SDK
export ANDROID_HOME="$HOME/Library/Android/sdk"
export PATH="$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools"

# Java
export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"

# VSCode
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

# Windsurf
export PATH="$HOME/.codeium/windsurf/bin:$PATH"

# mobiAI
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

# Docker completions (Docker Desktop — remove if using colima only)
if [ -d "$HOME/.docker/completions" ]; then
  fpath=($HOME/.docker/completions $fpath)
  autoload -Uz compinit
  compinit
fi

# conda
__conda_setup="$("$HOME/miniconda3/bin/conda" 'shell.zsh' 'hook' 2>/dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    [ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ] && \
      . "$HOME/miniconda3/etc/profile.d/conda.sh" || \
      export PATH="$HOME/miniconda3/bin:$PATH"
fi
unset __conda_setup
