FROM mirrors.nju.edu.cn/library/python:3.8.12-slim

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
ENV SHELL=/bin/bash TZ=Asia/Shanghai LANG=en_US.UTF-8 LANGUAGE=en_US:en

RUN <<EOT
#!/usr/bin/env bash
set -ex
export mirrors_repository=https://mirrors.nju.edu.cn
source /etc/os-release

sed -e 's|^# export LS_OPTIONS|export LS_OPTIONS|g' \
    -e 's|^# eval "$(dircolors)"|eval "$(dircolors)"|g' \
    -e 's|^# alias ls|alias ls|g' \
    -e 's|^# alias ll|alias ll|g' \
    -i /root/.bashrc
echo -e ". /usr/share/bash-completion/bash_completion" >> /root/.bashrc

ln -f /usr/share/zoneinfo/Asia/Shanghai /etc/localtime

if [[ -f /etc/apt/sources.list.d/debian.sources ]]; then
    cat > /etc/apt/sources.list.d/debian.sources << EOF
Types: deb
URIs: ${mirrors_repository}/debian
Suites: ${VERSION_CODENAME} ${VERSION_CODENAME}-updates ${VERSION_CODENAME}-backports
Components: main contrib non-free non-free-firmware
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg

Types: deb
URIs: ${mirrors_repository}/debian-security
Suites: ${VERSION_CODENAME}-security
Components: main contrib non-free non-free-firmware
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg
EOF
else
    cat > /etc/apt/sources.list << EOF
deb ${mirrors_repository}/debian/ ${VERSION_CODENAME} main contrib non-free
deb ${mirrors_repository}/debian/ ${VERSION_CODENAME}-updates main contrib non-free
# deb ${mirrors_repository}/debian/ ${VERSION_CODENAME}-backports main contrib non-free
deb ${mirrors_repository}/debian-security ${VERSION_CODENAME}-security main contrib non-free
EOF
fi

apt -o Acquire::https::Verify-Peer=false update
apt -o Acquire::https::Verify-Peer=false install -y apt-transport-https ca-certificates

apt update
apt install -y --no-install-recommends --no-install-suggests \
    bash-completion procps fontconfig locales iputils-ping curl wget p11-kit tzdata dumb-init unzip gnupg less
apt clean all && rm -rf /var/lib/apt/lists/* /var/cache/apt/*

cat > /etc/locale.gen << EOF
en_US.UTF-8 UTF-8
zh_CN.UTF-8 UTF-8
EOF
locale-gen

# pip config index-url
pip config set global.index-url https://mirrors.nju.edu.cn/pypi/simple

EOT

