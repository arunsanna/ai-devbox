FROM ubuntu:24.04

ARG TZ
ENV TZ="$TZ"
ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
  less \
  git \
  procps \
  sudo \
  fzf \
  zsh \
  man-db \
  unzip \
  gnupg2 \
  iptables \
  ipset \
  iproute2 \
  dnsutils \
  jq \
  python3 \
  python3-pip \
  curl \
  wget \
  build-essential \
  ca-certificates \
  software-properties-common \
  lsb-release \
  && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash - && \
  apt-get install -y nodejs

RUN curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg && \
  chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg && \
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | tee /etc/apt/sources.list.d/github-cli.list > /dev/null && \
  apt update && \
  apt install gh -y

RUN useradd -m -s /bin/zsh -G sudo devuser && \
  echo 'devuser ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

RUN mkdir -p /usr/local/share/npm-global && \
  chown -R devuser:devuser /usr/local/share

ARG USERNAME=devuser

RUN SNIPPET="export PROMPT_COMMAND='history -a' && export HISTFILE=/commandhistory/.bash_history" \
  && mkdir /commandhistory \
  && touch /commandhistory/.bash_history \
  && chown -R $USERNAME /commandhistory

ENV DEVCONTAINER=true

RUN mkdir -p /workspace /home/devuser/.claude && \
  chown -R devuser:devuser /workspace /home/devuser/.claude

# Create Claude settings.json with API key from environment variable
RUN echo '{}' > /home/devuser/.claude/settings.json && \
  chown devuser:devuser /home/devuser/.claude/settings.json

WORKDIR /workspace

COPY test-packages.sh /workspace/test-packages.sh
COPY test-auth.sh /workspace/test-auth.sh
COPY configure-claude.sh /workspace/configure-claude.sh
RUN chmod +x /workspace/test-packages.sh /workspace/test-auth.sh /workspace/configure-claude.sh

RUN ARCH=$(dpkg --print-architecture) && \
  wget "https://github.com/dandavison/delta/releases/download/0.18.2/git-delta_0.18.2_${ARCH}.deb" && \
  dpkg -i "git-delta_0.18.2_${ARCH}.deb" && \
  rm "git-delta_0.18.2_${ARCH}.deb"

USER devuser

ENV NPM_CONFIG_PREFIX=/usr/local/share/npm-global
ENV PATH=$PATH:/usr/local/share/npm-global/bin
ENV SHELL=/bin/zsh

RUN sh -c "$(wget -O- https://github.com/deluan/zsh-in-docker/releases/download/v1.2.0/zsh-in-docker.sh)" -- \
  -p git \
  -p fzf \
  -a "source /usr/share/doc/fzf/examples/key-bindings.zsh" \
  -a "source /usr/share/doc/fzf/examples/completion.zsh"

# AI CLI Tools - pinned versions for reproducibility
RUN npm install -g @anthropic-ai/claude-code@2.0.69

RUN npm install -g @openai/codex@0.72.0

CMD ["/bin/zsh"]