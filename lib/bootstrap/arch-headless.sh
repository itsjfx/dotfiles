#!/usr/bin/env bash
set -eu -o pipefail

sudo=()
(( EUID )) && sudo=(sudo)

get() { "${sudo[@]}" pacman -S --noconfirm --needed "$@"; }

"${sudo[@]}" pacman -Syu --noconfirm

case "$(grep -m1 '^vendor_id' /proc/cpuinfo | cut -d: -f2 | tr -d ' ')" in
    GenuineIntel) get intel-ucode ;;
    AuthenticAMD) get amd-ucode ;;
esac

# base system
get \
    base-devel \
    ca-certificates \
    sudo \
    man-db \
    man-pages \
    bash-completion \
    zsh \
    openssh \
    inetutils \
    psmisc \
    lsof \
    usbutils \
    pciutils \
    earlyoom \

# core cli
get \
    git \
    git-lfs \
    git-delta \
    git-filter-repo \
    github-cli \
    neovim \
    tree-sitter-cli \
    tmux \
    ripgrep \
    fd \
    bfs \
    fzf \
    bat \
    zoxide \
    yazi \
    jq \
    gron \
    colordiff \
    moreutils \
    ncdu \
    htop \
    tree \
    progress \
    bc \
    gawk \
    gettext \
    readline \
    whois \
    curl \
    wget \
    rsync \
    tar \
    zip \
    unzip \
    7zip \
    zstd \

# languages & toolchains
get \
    gcc \
    gdb \
    make \
    cmake \
    strace \
    ltrace \
    valgrind \
    shellcheck \
    protobuf \
    libxml2 \
    lua \
    python \
    python-pip \
    python-yaml \
    python-ruamel-yaml \
    uv \
    go \
    rustup \
    bun \
    fnm \
    mise \
    jdk21-openjdk \
    maven \
    gradle \

# networking
get \
    bind \
    mtr \
    socat \
    openbsd-netcat \
    nmap \
    tcpdump \
    ngrep \
    mitmproxy \
    proxychains-ng \
    wireguard-tools \

# containers, cloud, db clients
get \
    podman \
    podman-compose \
    podman-docker \
    aardvark-dns \
    aws-cli-v2 \
    postgresql \

"${sudo[@]}" systemctl enable --now earlyoom.service

rustup default &>/dev/null || rustup default stable

mkdir -p -m 700 "$HOME"/.ssh
