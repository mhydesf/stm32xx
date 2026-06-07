FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

ARG USERNAME
ARG UID
ARG GID

RUN groupadd --gid "${GID}" "${USERNAME}" && \
    useradd --uid "${UID}" --gid "${GID}" --create-home --shell /bin/bash "${USERNAME}"

RUN apt-get update && apt-get install -y --no-install-recommends \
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
    xsel \
    keychain \
    vim \
    ripgrep \
    fzf \
    gettext \
    pkg-config \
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

COPY --chown=${USERNAME}:${USERNAME} resources/bashrc /home/${USERNAME}/.bashrc

USER ${USERNAME}
WORKDIR /workspaces
