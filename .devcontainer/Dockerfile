FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

ARG USERNAME
ARG UID
ARG GID

RUN groupadd --gid "${GID}" "${USERNAME}" && \
    useradd --uid "${UID}" --gid "${GID}" --create-home --shell /bin/bash "${USERNAME}"

RUN apt-get update && apt-get install -y --no-install-recommends \
    locales \
    && locale-gen en_US.UTF-8

ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

RUN apt-get update && apt-get install -y --no-install-recommends \
    sudo \
    build-essential \
    cmake \
    ninja-build \
    make \
    unzip \
    git \
    python3 \
    python3-pip \
    python3-dev \
    python3.10-venv \
    gdb-multiarch \
    openocd \
    wget \
    curl \
    xz-utils \
    ca-certificates \
    htop \
    keychain \
    vim \
    ripgrep \
    fzf \
    gettext \
    pkg-config \
    tmux \
    bash-completion \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && \
    apt-get update && apt-get install -y --no-install-recommends nodejs && \
    npm install -g npm@11.16.0 tree-sitter-cli markdown-toc && \
    npm cache clean --force && \
    rm -rf /var/lib/apt/lists/*

RUN wget -qO- \
    https://developer.arm.com/-/media/Files/downloads/gnu/14.3.rel1/binrel/arm-gnu-toolchain-14.3.rel1-x86_64-arm-none-eabi.tar.xz \
    | tar -xJ -C /opt

ENV PATH="/opt/arm-gnu-toolchain-14.3.rel1-x86_64-arm-none-eabi/bin:${PATH}"

RUN git clone --depth 1 https://github.com/neovim/neovim.git /opt/neovim && \
    make -C /opt/neovim CMAKE_BUILD_TYPE=RelWithDebInfo && \
    make -C /opt/neovim install && \
    rm -rf /opt/neovim/.git

RUN mkdir -p /home/${USERNAME}/.tmux/plugins && \
    git clone https://github.com/tmux-plugins/tpm.git /home/${USERNAME}/.tmux/plugins/tpm && \
    chown -R ${USERNAME}:${USERNAME} /home/${USERNAME}/.tmux

RUN git clone https://github.com/ajeetdsouza/zoxide.git /opt/zoxide && \
    cd /opt/zoxide && \
    ./install.sh --bin-dir "/home/${USERNAME}/.local/bin" && \
    chown -R ${USERNAME}:${USERNAME} /home/${USERNAME}/.local

COPY --chown=${USERNAME}:${USERNAME} resources/bashrc /home/${USERNAME}/.bashrc

USER ${USERNAME}
WORKDIR /workspaces
