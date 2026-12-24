FROM mirrors.nju.edu.cn/library/ubuntu:22.04
LABEL MAINTAINER="yifengzis@qq.com"

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
ENV SHELL=/bin/bash TZ=Asia/Shanghai LANG=en_US.UTF-8 LANGUAGE=en_US:en

RUN <<EOT
#!/usr/bin/env bash
set -ex
export mirrors_repository=https://mirrors.nju.edu.cn
source /etc/os-release

case $(arch) in
    x86_64)
        echo "deb ${mirrors_repository}/ubuntu/ ${VERSION_CODENAME} main restricted universe multiverse
deb ${mirrors_repository}/ubuntu/ ${VERSION_CODENAME}-updates main restricted universe multiverse
deb ${mirrors_repository}/ubuntu/ ${VERSION_CODENAME}-security main restricted universe multiverse" > /etc/apt/sources.list
    ;;
    aarch64)
        echo "deb ${mirrors_repository}/ubuntu-ports/ ${VERSION_CODENAME} main restricted universe multiverse
deb ${mirrors_repository}/ubuntu-ports/ ${VERSION_CODENAME}-updates main restricted universe multiverse
deb ${mirrors_repository}/ubuntu-ports/ ${VERSION_CODENAME}-security main restricted universe multiverse" > /etc/apt/sources.list
    ;;
    *)
        echo -e "当前 CPU 架构暂未适配......"
    ;;
esac

apt -o Acquire::https::Verify-Peer=false update
apt -o Acquire::https::Verify-Peer=false install -y apt-transport-https ca-certificates

apt update
DEBIAN_FRONTEND=noninteractive apt install -y --no-install-recommends --no-install-suggests \
    bash-completion procps fontconfig locales iputils-ping curl wget p11-kit tzdata dumb-init unzip gnupg less \
    libgomp1
apt clean all && rm -rf /var/lib/apt/lists/* /var/cache/apt/*

ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime
echo -e ". /usr/share/bash-completion/bash_completion" >> /root/.bashrc

cat > /etc/locale.gen << EOF
en_US.UTF-8 UTF-8
zh_CN.UTF-8 UTF-8
EOF
locale-gen

EOT

