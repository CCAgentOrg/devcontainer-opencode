#!/bin/bash
# on-create.sh
# Runs ONCE when the Codespace/container is first created.
# Installs the OpenCode CLI binary via the official installer.
# ------------------------------------------------------------------
set -euo pipefail

echo "▸ Installing OpenCode CLI..."
curl -fsSL https://opencode.ai/install.sh | sh

export PATH="$HOME/.opencode/bin:$PATH"

if command -v opencode &>/dev/null; then
  echo "✓ opencode $(opencode --version) installed"
else
  echo "⚠ opencode binary not found after install — check ~/.opencode/bin"
fi
