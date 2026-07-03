# -------------------------------------------------------------------
# Devcontainer: OpenCode + oh-my-openagent (Ultimate Edition)
# Based on the oh-my-openagent project's dev image pattern:
#   Node 22 + Bun + tmux + git
# -------------------------------------------------------------------
FROM mcr.microsoft.com/devcontainers/javascript-node:22-bookworm

# Install system deps — bun, tmux, unzip, jq, fzf, ripgrep
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
 && apt-get install -y --no-install-recommends \
    tmux \
    unzip \
    jq \
    fzf \
    ripgrep \
    xdg-utils \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

# Install Bun (the JavaScript runtime the oh-my-openagent installer uses)
RUN curl -fsSL https://bun.sh/install | bash \
 && ln -sf "$HOME/.bun/bin/bun" /usr/local/bin/bun \
 && ln -sf "$HOME/.bun/bin/bunx" /usr/local/bin/bunx

# Install OpenCode — but skip if already installed by a lifecycle hook
# The on-create.sh handles the actual agent installation.
# This just ensures the install directory structure exists.
RUN mkdir -p "$HOME/.opencode/bin" \
 && chown -R node:node "$HOME/.opencode"

# Create a health-check alias so users can verify the setup
RUN echo 'alias oc-status="echo opencode: $(which opencode 2>/dev/null || echo not-installed); echo bun: $(bun --version 2>/dev/null || echo not-installed); echo omo: $(ls ~/.config/opencode/oh-my-openagent.jsonc 2>/dev/null && echo installed || echo not-installed)"' \
    >> /etc/bash.bashrc

USER node
WORKDIR /workspaces
