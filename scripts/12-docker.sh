#!/usr/bin/env bash
set -e

echo "==> Installing Docker CLI + colima (no Docker Desktop)"
brew install docker docker-compose docker-buildx colima 2>/dev/null || true

# Register buildx plugin
mkdir -p "$HOME/.docker/cli-plugins"
BUILDX_BIN="$(brew --prefix)/bin/docker-buildx"
[ -f "$BUILDX_BIN" ] && \
  ln -sf "$BUILDX_BIN" "$HOME/.docker/cli-plugins/docker-buildx"

# Start colima with Apple Silicon native VM
if colima status 2>/dev/null | grep -q "running"; then
  echo "==> colima already running"
else
  echo "==> Starting colima (Apple Silicon, VZ runtime)"
  colima start \
    --arch aarch64 \
    --vm-type vz \
    --vz-rosetta \
    --cpu 4 \
    --memory 8 \
    --disk 60
fi

docker context use colima 2>/dev/null || true

echo "✓ Docker via colima"
echo "  docker version: $(docker version --format '{{.Client.Version}}' 2>/dev/null)"
echo "  colima status:  $(colima status 2>/dev/null | head -1)"
