
FROM alpine:3.24

LABEL org.opencontainers.image.title="OpenCode Environment"
LABEL org.opencontainers.image.description="Alpine-based AI coding environment"
LABEL org.opencontainers.image.version="0.1.0"

ENV TZ=Asia/Taipei \
    HOME=/home/dev \
    SHELL=/bin/zsh \
    TERM=xterm-256color \
    OPENCODE_MODE=shell \
    OPENCODE_HOST=0.0.0.0 \
    OPENCODE_PORT=4096

# Install development tools and Node.js 26
RUN apk add --no-cache \
    ca-certificates \
    tzdata \
    nodejs-current \
    npm \
    git \
    curl \
    wget \
    iputils \
    openssh-client-default \
    bash \
    zsh \
    ripgrep \
    fzf \
    jq \
    python3 \
    py3-pip \
    build-base \
    linux-headers \
    nano \
    vim \
    less \
    && node --version \
    && npm --version \
    && node -e "if (process.versions.node.split('.')[0] !== '26') process.exit(1)"

#Install Opencode via npm
RUN npm install -g opencode-ai \
    && opencode --version

# Create non-root user
RUN addgroup -g 1000 dev \
    && adduser -D -u 1000 -G dev -s /bin/zsh dev

# Create directories
RUN mkdir -p \
    /workspace \
    /home/dev/.config/opencode \
    /home/dev/.local/share/opencode \
    /home/dev/.ssh \
    && chown -R dev:dev /workspace /home/dev

# Zsh configuration
RUN printf '%s\n' \
    'autoload -Uz compinit && compinit -i' \
    'HISTFILE=~/.zsh_history' \
    'HISTSIZE=10000' \
    'SAVEHIST=10000' \
    'setopt SHARE_HISTORY' \
    'setopt AUTO_CD' \
    'setopt INTERACTIVE_COMMENTS' \
    > /home/dev/.zshrc \
    && chown dev:dev /home/dev/.zshrc

COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /workspace

USER dev

EXPOSE 4096

ENTRYPOINT ["/bin/sh", "/usr/local/bin/entrypoint.sh"]
