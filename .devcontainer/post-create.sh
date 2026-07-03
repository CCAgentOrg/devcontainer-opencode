#!/bin/bash
# post-create.sh
# Runs after the container is created.
# Installs oh-my-openagent (Ultimate Edition for OpenCode)
# and wires up provider auth from environment variables.
# ------------------------------------------------------------------
set -euo pipefail

export PATH="$HOME/.opencode/bin:$HOME/.bun/bin:$PATH"

echo "▸ Installing oh-my-openagent (Ultimate Edition)..."

# ── Detect provider subscriptions from env vars ──────
CLAUDE_FLAG="--claude=no"
OPENAI_FLAG="--openai=no"
GEMINI_FLAG="--gemini=no"
COPILOT_FLAG="--copilot=no"

if [ -n "${ANTHROPIC_API_KEY:-}" ]; then
  CLAUDE_FLAG="--claude=yes"
  echo "  → Anthropic API key detected"
fi

if [ -n "${OPENAI_API_KEY:-}" ]; then
  OPENAI_FLAG="--openai=yes"
  echo "  → OpenAI API key detected"
fi

if [ -n "${GOOGLE_API_KEY:-}" ]; then
  GEMINI_FLAG="--gemini=yes"
  echo "  → Google API key detected"
fi

if [ -n "${GITHUB_TOKEN:-}" ]; then
  COPILOT_FLAG="--copilot=yes"
  echo "  → GitHub token detected (Copilot fallback)"
fi

# ── Run the oh-my-openagent installer ────────────────
# Non-interactive mode; flags auto-detect subscriptions.
bunx oh-my-openagent install \
  --no-tui \
  --platform=opencode \
  "$CLAUDE_FLAG" \
  "$OPENAI_FLAG" \
  "$GEMINI_FLAG" \
  "$COPILOT_FLAG" \
  --skip-auth

# ── Verify ────────────────────────────────────────────
echo ""
if [ -f "$HOME/.config/opencode/oh-my-openagent.jsonc" ]; then
  echo "✓ oh-my-openagent installed and configured"
else
  echo "⚠ Config not found at ~/.config/opencode/oh-my-openagent.jsonc"
  echo "  You can re-run: bunx oh-my-openagent install"
fi

echo ""
echo "──────────────────────────────────────────────────────"
echo "  Setup complete! Next steps:"
echo "  1. Run:      opencode"
echo "  2. Type:     ulw <your-task>    (ultrawork mode)"
echo "  3. Or:       /init-deep         (project awareness)"
echo "──────────────────────────────────────────────────────"
