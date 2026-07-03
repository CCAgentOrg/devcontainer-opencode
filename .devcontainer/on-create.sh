#!/bin/bash
# on-create.sh
# Runs ONCE when the Codespace/container is first created.
# Installs the OpenCode CLI binary via the official install script.
# Falls back to npm if the install script URL changes.
# ------------------------------------------------------------------
set -euo pipefail

echo "▸ Installing OpenCode CLI..."

# Try the official install script first
if curl -fsSL https://opencode.ai/install | bash; then
  echo "✓ Installed via install script"
else
  echo "  Install script failed — falling back to npm..."
  npm install -g opencode-ai
fi

export PATH="$HOME/.opencode/bin:$PATH"

if command -v opencode &>/dev/null; then
  echo "✓ opencode $(opencode --version) ready"
else
  echo "⚠ opencode binary not found — try: npm install -g opencode-ai"
fi
