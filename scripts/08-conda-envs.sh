#!/usr/bin/env bash
set -e
DOTFILES="${1:-$(cd "$(dirname "$0")/.." && pwd)}"

if ! command -v conda &>/dev/null; then
  echo "⚠ conda not found"
  echo "  Install Miniconda first: https://docs.conda.io/en/latest/miniconda.html"
  echo "  Then re-run: bash scripts/08-conda-envs.sh"
  exit 0
fi

echo "==> Creating conda env: data-env"
conda env create -f "$DOTFILES/conda/data-env.yml" --force

echo "==> Creating conda env: backend"
conda env create -f "$DOTFILES/conda/backend-env.yml" --force

echo ""
echo "✓ conda envs done"
echo "  Activate with: conda activate data-env | conda activate backend"
