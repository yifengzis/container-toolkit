FROM docker.io/library/debian:13

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
ENV SHELL=/bin/bash TZ=Asia/Shanghai LANG=en_US.UTF-8 LANGUAGE=en_US:en

RUN <<EOT
#!/usr/bin/env bash
set -ex

export mirrors_repository=https://mirrors.nju.edu.cn
source /etc/os-release

cat > /root/.bashrc << 'EOF'
# ~/.bashrc: executed by bash(1) for non-login shells.

# You may uncomment the following lines if you want 'ls' to be colorized:
export LS_OPTIONS='--color=auto'
eval "$(dircolors)"
alias ls='ls $LS_OPTIONS'
alias ll='ls $LS_OPTIONS -l'

# Some more alias to avoid making mistakes:
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

[[ -f /etc/profile.d/bash_completion.sh ]] && . /usr/share/bash-completion/bash_completion
EOF

ln -snf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime

cat > /etc/apt/sources.list.d/debian.sources << EOF
Types: deb
URIs: ${mirrors_repository}/debian
Suites: ${VERSION_CODENAME} ${VERSION_CODENAME}-updates
Components: main contrib non-free non-free-firmware
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg

Types: deb
URIs: ${mirrors_repository}/debian-security
Suites: ${VERSION_CODENAME}-security
Components: main contrib non-free non-free-firmware
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg
EOF

apt -o Acquire::https::Verify-Peer=false update
apt -o Acquire::https::Verify-Peer=false install -y ca-certificates

apt update
DEBIAN_FRONTEND=noninteractive apt install -y \
    --no-install-recommends --no-install-suggests \
    bash-completion procps fontconfig locales iputils-ping curl wget p11-kit tzdata dumb-init unzip gnupg less gettext-base iproute2 jq tree \
    dbus systemd-sysv sudo man-db

apt clean && rm -rf /var/lib/apt/lists/* /var/cache/apt/*

cat > /etc/locale.gen << EOF
en_US.UTF-8 UTF-8
zh_CN.UTF-8 UTF-8
EOF
locale-gen

systemctl set-default multi-user.target
truncate -s 0 /etc/machine-id
ln -sfn /etc/machine-id /var/lib/dbus/machine-id
EOT

ENV container=container
STOPSIGNAL SIGRTMIN+3
CMD ["/sbin/init"]
