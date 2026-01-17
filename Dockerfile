FROM debian:stable-slim

# ---- system setup (build-time only) ----
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git \
        xz-utils \
        ripgrep \
        python3 \
        python3-venv \
        python3-pip && \
    rm -rf /var/lib/apt/lists/*

# ---- install Neovim (no system package dependency at runtime) ----
RUN curl -L https://github.com/neovim/neovim/releases/latest/download/nvim-linux64.tar.gz \
    | tar xz -C /opt

# ---- create unprivileged user ----
RUN useradd -m -s /bin/bash devuser

# ---- switch to unprivileged user ----
USER devuser
WORKDIR /home/devuser

# ---- user-local XDG paths ----
ENV PATH="/opt/nvim-linux64/bin:/home/devuser/.local/bin:$PATH"
ENV XDG_CONFIG_HOME="/home/devuser/.config"
ENV XDG_DATA_HOME="/home/devuser/.local/share"
ENV XDG_CACHE_HOME="/home/devuser/.cache"
ENV XDG_STATE_HOME="/home/devuser/.local/state"

# ---- copy Neovim config (THIS IS THE FIX) ----
COPY --chown=devuser:devuser . /home/devuser/.config/nvim

# ---- create required runtime dirs ----
RUN mkdir -p \
    /home/devuser/.local/share/nvim \
    /home/devuser/.cache/nvim \
    /home/devuser/.local/state/nvim

CMD ["nvim"]

