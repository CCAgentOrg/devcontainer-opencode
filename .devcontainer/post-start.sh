#!/bin/bash
# post-start.sh
# Runs every time the container starts.
# Lightweight: ensures PATH is correct and config is valid.
# ------------------------------------------------------------------
set -euo pipefail

export PATH="$HOME/.opencode/bin:$HOME/.bun/bin:$PATH"

# Ensure opencode is on PATH for interactive shells too
if ! grep -q "opencode/bin" ~/.bashrc 2>/dev/null; then
  echo 'export PATH="$HOME/.opencode/bin:$HOME/.bun/bin:$PATH"' >> ~/.bashrc
fi

# Quick sanity check
if command -v opencode &> /dev/null; then
  echo "✓ opencode $(opencode --version) ready"
else
  echo "⚠ opencode not in PATH — run: source ~/.bashrc"
fi
