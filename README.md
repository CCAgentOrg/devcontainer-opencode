# OpenCode + oh-my-openagent Devcontainer

A ready-to-use **GitHub Codespaces** / **VS Code Dev Containers** setup with:

- **[OpenCode](https://opencode.ai)** — open-source AI coding agent (TUI + CLI)
- **[oh-my-openagent](https://github.com/code-yeongyu/oh-my-openagent)** (Ultimate Edition) — multi-agent orchestration harness with 11 specialist agents, 54+ lifecycle hooks, built-in MCPs, slash commands, Team Mode, and `ultrawork` orchestration
- **Node.js 22** + **Bun** + **tmux** + **ripgrep** + **fzf** — all the tooling agents expect
- **Biome** for formatting, **GitHub Copilot** inline — IDE pre-configured

## Quick Start

### 1. Add to a repository

Copy the `.devcontainer/` folder into any repo and push:

```bash
# From your project root:
cp -r /path/to/devcontainer-opencode/.devcontainer/ .devcontainer/
git add .devcontainer/
git commit -m "Add devcontainer: OpenCode + oh-my-openagent"
git push
```

### 2. Open in Codespaces

Click **Code → Create codespace** on GitHub, or from VS Code: `Ctrl+Shift+P → Dev Containers: Reopen in Container`.

### 3. Set your provider keys

Add these as **Codespaces secrets** (Settings → Secrets and variables → Codespaces) or as a repo `.env` file:

| Secret | Purpose | Where to get it |
|--------|---------|-----------------|
| `ANTHROPIC_API_KEY` | Claude models (Sisyphus, Metis, etc.) | https://console.anthropic.com/ |
| `OPENAI_API_KEY` | GPT models (Oracle, Hephaestus, etc.) | https://platform.openai.com/api-keys |
| `GOOGLE_API_KEY` | Gemini models (Explore, Librarian) | https://aistudio.google.com/apikey |
| `GITHUB_TOKEN` | Copilot fallback (auto-available in Codespaces) | — |

The `post-create.sh` script auto-detects which variables are set and feeds them to the oh-my-openagent installer with the right flags. No manual install steps needed.

### 4. Verify

After the container builds, run:

```bash
# Status alias
oc-status

# Or individually:
opencode --version
bunx oh-my-openagent doctor
```

## What Gets Installed

| Component | Where | Purpose |
|-----------|-------|---------|
| **OpenCode** binary | `~/.opencode/bin/opencode` | AI coding agent (TUI + CLI) |
| **oh-my-openagent** plugin | `~/.config/opencode/oh-my-openagent.jsonc` | Multi-agent harness |
| **oh-my-openagent** agent configs | `~/.config/opencode/agents/` | 11 specialist agent definitions |
| **Bun** | `/usr/local/bin/bun` | JS runtime for omo installer & scripts |
| **Provider auth** | `~/.local/share/opencode/auth.json` | Wired from env vars at setup |

## oh-my-openagent Agents

The Ultimate Edition gives you 11 agents orchestrated via the `ultrawork` keyword:

| Agent | Role | Best Model |
|-------|------|------------|
| **Sisyphus** | Main ultraworker | Claude Opus 4.7 |
| **Metis** | Plan reviewer | Claude Sonnet 4.6 |
| **Prometheus** | Strategic planner | Claude Opus / GPT-5.5 |
| **Atlas** | Todo orchestrator | Claude Sonnet / Kimi K2.6 |
| **Oracle** | Architecture/debugging | GPT-5.5 |
| **Hephaestus** | Deep autonomous worker | GPT-5.5 |
| **Momus** | High-accuracy reviewer | GPT-5.5 |
| **Explore** | Fast codebase grep | GPT-5.4 Mini Fast |
| **Librarian** | Docs/code search | GPT-5.4 Mini Fast |
| **Multimodal Looker** | Vision/screenshots | GPT-5.5 |

Just type `ultrawork` in any OpenCode session to activate orchestration mode.

## Port Forwarding

| Port | Service | Auto-forward |
|------|---------|--------------|
| 4096 | OpenCode Web UI | Notify |
| 4173 | Preview | Open browser |
| 5173 | Vite dev server | Open browser |
| 3000 | App server | Open browser |

OpenCode exposes a web UI at a random port. If you prefer the browser-based "Desktop" feel over the terminal TUI, run `opencode` and it'll pop the URL in your terminal — forward the port and open it.

## Lifecycle

| Hook | When | What it does |
|------|------|--------------|
| `onCreateCommand` | First build | Downloads OpenCode binary |
| `postCreateCommand` | After first build | Runs oh-my-openagent installer with auto-detected provider flags |
| `postStartCommand` | Every start | Ensures PATH, quick sanity check |

All three are idempotent — safe to re-run.

## Devcontainer Feature Reference

The official OpenCode devcontainer feature is also available if you prefer a composable approach:

```json
"features": {
  "ghcr.io/danzilberdan/devcontainers/opencode:0": {}
}
```

This setup uses a full Dockerfile + lifecycle scripts instead, giving you:
- Complete control over the image
- oh-my-openagent pre-installed
- Bun pre-installed
- All lifecycle hooks configured end-to-end
